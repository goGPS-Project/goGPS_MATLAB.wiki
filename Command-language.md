# goGPS command language
goGPS have been designed to be flexible and expandable. To allow different types of processing and complex operations a pseudo-language have been created. It allows sequential and parallel operations. On this page, the meaning of all the commands can be found. For a short Help on all the commands available type `goHelpCommands` in MATLAB command window.
![goGPS Language Help](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_LanguageHelp.png)
To be able to understand how goGPS works it is necessary to make a brief recap on the internal organization of the data. goGPS is object-oriented, every receiver is considered a unique _GNSS_Station_, internally the software stores data in two objects: _work_, and _out_. _Work_ is an object of class Receiver_Work_Space and contains the observations and everything is needed for the computation of the results of a single session, _out_ is an object of class Receiver_Output and collects the output of a receiver for all the sessions. The results stored in the _work_ object are pushed to _out_ only when the `PUSHOUT` command is issued. The following flags select the output to be kept. **Note:** the data stored in _out_ can take a lot of RAM space, this is the reason for the possibility of selecting what must be kept.


The goGPS language uses a basic fixed structure to perform commands: an external `FOR` loop running on the sessions to process, and optionally internal loops on the receivers to process. 

A basic example structure is the following:

```
FOR S*
   <some commands>
   PUSHOUT T*
END
```

Every `FOR` loop must be terminated with an `END`. To save the results of the processing in the out part of the receiver `PUSHOUT` is called on all the target receivers.