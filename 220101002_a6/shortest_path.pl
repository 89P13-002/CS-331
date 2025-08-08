% Defining dynamic predicates that can be asserted and retracted during execution
:- dynamic mazelink/2.    % For edge connections between nodes
:- dynamic faultynode/1.  % For the faulty nodes in the maze
:- dynamic visited/1.     % Tracks visited nodes during BFS
:- dynamic path_to/2.     % Storing the parent node 
:- dynamic node_dist/2.   % Storing the distance from the source node

% Reset data of earlier runs
clear_data :- 
    retractall(visited(_)),    % Removing all visited node
    retractall(path_to(_,_)),  % Removing all path relationships
    retractall(node_dist(_,_)). % Removing all distance records

% Adding a node to the faulty list if absent
add_faulty(Node) :- 
    (faultynode(Node) -> true; assertz(faultynode(Node))).

% Adding list of nodes to the faulty list recursively
add_faulty_list([]). 
add_faulty_list([H|T]) :-
    add_faulty(H),  
    add_faulty_list(T).

% Removing a node from the faulty list
remove_faulty(Node) :- 
    retractall(faultynode(Node)).

% Removing a list of nodes from the faulty list recursively
remove_faulty_list([]).  
remove_faulty_list([H|T]) :- 
    remove_faulty(H),
    remove_faulty_list(T).

% BFS fun for finiding sortest path 
bfs(Src, Dst, Result) :- 
    clear_data,
    
    % Checking if source or destination is faulty
    (faultynode(Src); faultynode(Dst)) ->
        (write('Error : Source or destination is a faulty node.'), nl, fail);
    
    % Initializing the search
    assertz(visited(Src)),     % Marking source as visited
    assertz(node_dist(Src,0)), % Setting source distance to 0
    bfs_fun([Src], Dst, Result), % Start BFS with source in queue
    print_path(Src, Dst).      % For printing the taken path

% base case: empty queue, no path found
bfs_fun([], _, _) :-
    !, fail.

% destination reached 
bfs_fun([Dst|_], Dst, Dist) :- 
    node_dist(Dst, Dist), !.

bfs_fun([Current|RestQueue], Dst, Result) :- 
    node_dist(Current, CurrentDist),  % Get the current node distance
    NextDist is CurrentDist + 1,  
    
    % Finding all valid neighbors of current node 
    (bagof(Next, valid_neighbour(Current, Next), Neighbours) -> true; Neighbours = []),
    
    % Update path and dist to all neighbors
    record_path_and_dist(Current, Neighbours, NextDist),
    
    % Marking neighbors as visited
    mark_visited(Neighbours),
    
    % Add the neighbors to the end of the queue
    append(RestQueue, Neighbours, NewQueue),
    
    bfs_fun(NewQueue, Dst, Result).

% Checking that neighbor should be connected , not faulty and not visited
valid_neighbour(Node, Next) :- 
    mazelink(Node, Next),    % must be a link between nodes
    \+ faultynode(Next),     % Neighbor is not faulty
    \+ visited(Next).        % Neighbor has not been visited


mark_visited([]).  
mark_visited([H|T]) :-
    assertz(visited(H)),  
    mark_visited(T).

% Recording path and distance for all nodes in neighbor list
record_path_and_dist(_, [], _). 
record_path_and_dist(Current, [Next|Rest], Dist) :-
    assertz(node_dist(Next, Dist)), 
    assertz(path_to(Next, Current)),
    record_path_and_dist(Current, Rest, Dist).

% Printing the path from source to destination
print_path(Src, Dst) :-
    collect_path(Dst, Src, RevPath),  % get the path in reverse order
    reverse(RevPath, Path),           % reverse the path list 
    write('Path taken : '),
    print_path_list(Path),       
    nl,
    node_dist(Dst, Dist),
    write('Total distance : '), write(Dist),
    nl.

% Fun to get the path from destination to source
collect_path(Current, Current, [Current]).
collect_path(Current, Start, [Current|RestPath]) :-
    path_to(Current, Prev),      % Get previous node in path
    collect_path(Prev, Start, RestPath).

% Printing taken path
print_path_list([]).
print_path_list([Only]) :- write(Only), !.
print_path_list([H|T]) :- 
    write(H), write('->'),
    print_path_list(T).