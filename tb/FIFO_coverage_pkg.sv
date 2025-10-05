package FIFO_coverage_pkg;
    import FIFO_transaction_pkg::*;

    class FIFO_coverage;
        FIFO_transaction F_cvg_txn;

        covergroup fifo_cg; 

            // FIFO_2, FIFO_3
            wr_cp: coverpoint F_cvg_txn.wr_en;
            rd_cp: coverpoint F_cvg_txn.rd_en;
            full_cp: coverpoint F_cvg_txn.full;
            empty_cp: coverpoint F_cvg_txn.empty;
            // FIFO_6, FIFO_7
            almostfull_cp: coverpoint F_cvg_txn.almostfull;
            almostempty_cp: coverpoint F_cvg_txn.almostempty;
            // FIFO_4, FIFO_5
            overflow_cp: coverpoint F_cvg_txn.overflow;
            underflow_cp: coverpoint F_cvg_txn.underflow;
            // FIFO_2
            wr_ack_cp: coverpoint F_cvg_txn.wr_ack;

            // FIFO_2, FIFO_9, FIFO_10
            cross_full: cross wr_cp, rd_cp, full_cp {
                // Cannot have simultaneous write and read when FIFO is full
                // Design only performs read operation in this case
                ignore_bins full_wr_rd = binsof(full_cp) intersect {1} && 
                                          binsof(wr_cp) intersect {1}   && 
                                          binsof(rd_cp) intersect {1};
                // When reading from a full FIFO, the state immediately changes from 
                // full to almost-full in the next clock cycle. 
                // The sampling occurs after the state transition, 
                // so it can never capture the full flag and rd_en=1, wr_en=0
                ignore_bins full_rd_only = binsof(full_cp) intersect {1} && 
                                            binsof(wr_cp) intersect {0}   && 
                                            binsof(rd_cp) intersect {1};
            }
            // FIFO_3, FIFO_9, FIFO_10
            cross_empty: cross wr_cp, rd_cp, empty_cp;
            // FIFO_6
            cross_almostfull: cross wr_cp, rd_cp, almostfull_cp;
            // FIFO_7
            cross_almostempty: cross wr_cp, rd_cp, almostempty_cp;
            // FIFO_4
            cross_overflow: cross wr_cp, rd_cp, overflow_cp {
                // Overflow only occurs when wr_en=1, full=1
                // No overflow when write disabled
                ignore_bins overflow_no_wr = binsof(overflow_cp) intersect {1} && 
                                              binsof(wr_cp) intersect {0};
            }
            // FIFO_5
            cross_underflow: cross wr_cp, rd_cp, underflow_cp {
                // Underflow only occurs when rd_en=1, empty=1
                // No underflow when read is disabled
                ignore_bins underflow_no_rd = binsof(underflow_cp) intersect {1} && 
                                               binsof(rd_cp) intersect {0};
            }
            // FIFO_2
            cross_wr_ack: cross wr_cp, rd_cp, wr_ack_cp {
                // Write acknowledge requires write enable
                ignore_bins wr_ack_no_wr = binsof(wr_ack_cp) intersect {1} && 
                                            binsof(wr_cp) intersect {0};
            }
        endgroup

        function new();
            fifo_cg = new;
            F_cvg_txn = new;
        endfunction

        function void sample_data(FIFO_transaction F_txn);
            F_cvg_txn = F_txn;
            fifo_cg.sample();
        endfunction
    endclass
endpackage