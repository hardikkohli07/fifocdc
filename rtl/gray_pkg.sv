package gray_pkg;

    // ------------------------------------------------------------
    // Binary to Gray Conversion
    // ------------------------------------------------------------
    function automatic logic [WIDTH-1:0] bin2gray
    #(
        parameter int WIDTH = 5
    )
    (
        input logic [WIDTH-1:0] bin
    );

        bin2gray = (bin >> 1) ^ bin;

    endfunction


    // ------------------------------------------------------------
    // Gray to Binary Conversion
    // ------------------------------------------------------------
    function automatic logic [WIDTH-1:0] gray2bin
    #(
        parameter int WIDTH = 5
    )
    (
        input logic [WIDTH-1:0] gray
    );

        logic [WIDTH-1:0] bin;

        bin[WIDTH-1] = gray[WIDTH-1];

        for (int i = WIDTH-2; i >= 0; i--)
            bin[i] = bin[i+1] ^ gray[i];

        gray2bin = bin;

    endfunction

endpackage