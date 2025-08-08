Steps to Execute the Code:  
1. Open a terminal and navigate to the directory containing the `shortest_path.pl` file.  
2. Execute the following commands in sequence:  

$ swipl
?- ['Mazedata', 'shortest_path'].       
?- remove_faulty_list([dynamic_node_list]).   // if want to add to add new faulty node
?- add_faulty_list([dynamic_node_list]).      // if want to remove some faulty node
?- bfs(start_node, dest_node, dist).          // call the fun 


Eample run for the fun

abhishek@ABHISHEK:/mnt/c/Users/91635/Desktop/ass6$ swipl
Welcome to SWI-Prolog (threaded, 64 bits, version 8.4.2)
SWI-Prolog comes with ABSOLUTELY NO WARRANTY. This is free software.
Please run ?- license. for legal details.

For online help and background, visit https://www.swi-prolog.org
For built-in help, use ?- help(Topic). or ?- apropos(Word).

?- ['Mazedata', 'shortest_path'].
true.

?- remove_faulty_list([51,61]).
true.

?- add_faulty_list([62]).
true.

?- bfs(10,71,Dist).
Path taken : 10->11->12->13->14->24->34->44->54->53->52->51->61->71
Total distance : 13
Dist = 13 .

?-