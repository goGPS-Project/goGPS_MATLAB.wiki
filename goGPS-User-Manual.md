# goGPS 1.0  
## A MATLAB software for the processing of static GNSS receivers

goGPS is a software created for processing GNSS raw data. It was originally written specifically to work with GPS single-frequency low-cost receivers but now it can fully exploit multi-constellation, multi-frequency, multi-tracking observations. goGPS implements multiple algorithms to analyze the data, and at the moment these include two main Least Squares (LS) engines: one working on combination of observables (e.g. iono-free observations) and one able to use all the frequencies and trackings logged without performing any combinations (ionospheric delay are parameters of the normal equations).

## A bit of history
It was the year 2007 at Politecnico di Milano - Como campus, in the beginning, there was a set of routines used to teach the students GPS data processing and Kalman filtering. At that time a Eugenio Realini and Mirko Reguzzoni started to believe that there could have been space for a new GPS processing software based on MATLAB language. With the help of some students (the founding fathers), they started working on building a complete software-based on Kalman filter processing. The first release of goGPS dates back to 2009.
![goGPS_history](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_History.png)
...to be continued...