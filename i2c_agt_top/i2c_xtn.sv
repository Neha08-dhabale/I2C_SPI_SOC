class i2c_xtn extends uvm_sequence_item;
`uvm_object_utils(i2c_xtn)

rand logic wr ;
 logic rst ;
rand logic[6:0] addr;
rand logic[7:0] din;

logic[7:0] datard;
logic done;


virtual function string convert2string();

 string result =  $sformatf("wr = %0d rst= %0d addr = %0d din = %0d datard = %0d done = %0d", wr,rst,addr,din,datard,done);

 return result;

 endfunction

function new (string name="i2c_xtn");
super.new(name);
endfunction

/*function void  do_print (uvm_printer printer);
    super.do_print(printer);


  	  //       	starting name    bitstream value     size       radix for printing
         printer.print_field( "addr", this.addr, 7, UVM_DEC );
   	 printer.print_field( "wr", this.wr,'1, UVM_DEC );
   	 printer.print_field( "din",this.din, 8, UVM_DEC );
	 printer.print_field( "datard", this.datard, 1, UVM_DEC);
	 printer.print_field( "done",  this.done, 1, UVM_DEC );

    

endfunction
*/


endclass


