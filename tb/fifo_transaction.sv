typedef enum bit {
    WRITE,
    READ
} tr_type_e;

class fifo_transaction #(parameter DATA_WIDTH = 32);

    //------------------------------------------------------------
    // Transaction Fields
    //------------------------------------------------------------

    rand tr_type_e                 type;
    rand logic [DATA_WIDTH-1:0]    data;

    time timestamp;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------

    function new();
    endfunction

    //------------------------------------------------------------
    // Copy
    //------------------------------------------------------------

    function fifo_transaction #(DATA_WIDTH) copy();

        fifo_transaction #(DATA_WIDTH) tr;

        tr = new();

        tr.type      = this.type;
        tr.data      = this.data;
        tr.timestamp = this.timestamp;

        return tr;

    endfunction

endclass