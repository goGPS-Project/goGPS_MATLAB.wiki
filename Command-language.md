# goGPS command language
goGPS have been designed to be flexible and expandable. To allow different types of processing and complex operations a pseudo-language have been created. It allows sequential and parallel operations. On this page, the meaning of all the commands can be found. For a short Help on all the commands available type `goHelpCommands` in MATLAB command window.
![goGPS Language Help](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_LanguageHelp.png)

## Receiver data organization
To be able to understand how goGPS works it is necessary to make a brief recap on the internal organization of the data. goGPS is object-oriented, every receiver is considered a unique _GNSS_Station_, internally the software stores data in two objects: _work_, and _out_. _Work_ is an object of class Receiver_Work_Space and contains the observations and everything is needed for the computation of the results of a single session, _out_ is an object of class Receiver_Output and collects the output of a receiver for all the sessions. The results stored in the _work_ object are pushed to _out_ only when the `PUSHOUT` command is issued. The following flags select the output to be kept. **Note:** the data stored in _out_ can take a lot of RAM space, this is the reason for the possibility of selecting what must be kept.

## Minimal script
The goGPS language uses a basic fixed structure to perform commands: an external `FOR` loop running on the sessions to process, and optionally internal loops on the receivers to process. Without a session loop, goGPS cannot basically do anything, this loop initializes the receiver work-spaces and prepares the needed resources (e.g. load orbits).

A basic example structure is the following:

```
FOR S*
   <some commands>
   PUSHOUT T*
END
<some commands>
```

Every `FOR` loop must be terminated with an `END`. Sessions must be selected according to "[How to select sessions](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Command-language#how-to-select-sessions)" and receivers according to "[How to select receivers](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Command-language#how-to-select-receivers)"

###PUSHOUT
To save the results of the processing in the out part of the receiver `PUSHOUT` is called on all the target receivers. At least one target receiver must be specified. The results to be copied from the receiver work-space (of a single session) to the receiver output (of multiple sessions) are specified in the [processing panel](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-processing)

_**Usage example:**_
```
PUSHOUT T*
```

## How to select sessions
After the keyword `FOR` the letter S (**S**ession) follows, to indicate the number of the session(s) to process iteratively various options are given to the user:
 * **`S*`** - the symbol `'*'` is used to indicate ALL the sessions, and will make goGPS iterate from session 1 (the first) to the last that is set to be processed;
 * **`S1,2,5,6`** - separating numbers with the `','` symbol makes goGPS process the session in the selected order;
 * **`S3:6`** - using the symbol `':'` it is possible to select a list of sessions, in this example, the sessions 3,4,5,6 will be processed;
 * **`S1:7:30`** - similarly to the previous case, like in MATLAB syntax it is possible to provide a _step_ to generate the list of sessions to be processed, in this example, the sessions 1,8,22,29 will be processed;
 * **`S10:END`** the  keyword `END` or `E` indicates the last session.

Combinations of the above are possible: e.g. **`S1:3,6,24:2:30`** will select sessions 1,2,3,6,24,26,28,30.

## How to select receivers
In goGPS language, the user needs to define the receivers that have to be processed or used for particular goals, some commands require different "types" of receivers:
 * **`T*`** this indicates **T**arget receivers, these are the receivers on which the commands will act directly;
 * **`R*`** this indicates **R**eference receivers, these are the receiver used by the commands for special purposes, e.g. reference receiver in a network adjustment, or reference receiver in an interpolation procedure;
 * **`P*`** this indicates receivers to be **P**assed as is, in a parallel loop the receiver indicates with the "P" letter will be sent to all the parallel slaves.
As for the sessions, the user can apply the same numbering convention of the sessions:
 * **`T*`** - the symbol `'*'` is used to indicate ALL the receivers, and will make goGPS iterate from receiver 1 (the first) to the last available;
 * **`T1,2,5,6`** - separating numbers with the `','` symbol makes goGPS process the receiver in the selected order;
 * **`T3:6`** - using the symbol `':'` it is possible to select a list of receivers, in this example, the receivers 3,4,5,6 will be processed;
 * **`T1:7:30`** - similarly to the previous case, like in MATLAB syntax it is possible to provide a _step_ to generate the list of receivers to be processed, in this example, the receivers 1,8,22,29 will be processed;
 * **`T10:END`** the keyword `END` or `E` indicates the last receiver. 

Combinations of the above are possible: e.g. **`T1:3,6,24:2:30`** will select receivers 1,2,3,6,24,26,28,30.

## Main commands
The minimal commands needed for processing GNSS data are three: `LOAD`, `PREPRO`, `PPP` or optionally `NET`, knowing these plus the session loop allows processing some data.

An example of PPP processing can be
```
FOR S*
   LOAD T*
   PREPRO T*
   PPP T*
   PUSHOUT T*
END
```

or a Network adjustment with the first receiver used as reference:

```
FOR S*
   LOAD T*
   PREPRO T*
   NET T* R1
   PUSHOUT T*
END
```

The [setting panels](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#gogps-settings) are used to define the main options of these parameters but some modifiers can be used in the goGPS language.

Here it follows the description of each command.

### LOAD

_**Usage example:**_
```
LOAD T* @30s -s=GE
```
### PREPRO
_**Usage example:**_
```
PREPRO T* -s=G
```

### PPP

_**Usage example:**_
```
PPP T*
```
### NET

_**Usage example:**_
```
NET T* R1 -IONO -U
```


