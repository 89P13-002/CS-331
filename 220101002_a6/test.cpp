#include<bits/stdc++.h>
typedef long long int lli;
using namespace std;

void solve();
vector<vector<int>> gp;
map<int,int> faulty;

void init(int n, int m) {
    gp.clear();
    gp.resize(n * m);
    
    // Connect vertical neighbors
    for(int i = 0; i < m; i++) {
        for(int j = 1; j < n; j++) {
            int x = i * n + j;
            int y = i * n + j - 1;
            gp[x].push_back(y);
            gp[y].push_back(x);
        }
    }
    
    // Connect horizontal neighbors
    for(int i = 0; i < n; i++) {
        for(int j = 1; j < m; j++) {
            int x = i + j * n;
            int y = i + (j - 1) * n;
            gp[x].push_back(y);
            gp[y].push_back(x);
        }
    }
}

void check(int n, int m) {
    cout << "Graph adjacency list:\n";
    for(int i = 0; i < n * m; i++) {
        cout << "Node " << i << ": ";
        for(auto cc : gp[i]) {
            cout << cc << " ";
        }
        cout << "\n";
    }
}

void add_faulty() {
    faulty.clear();
    cout << "Enter nodes to mark as faulty (Enter -1 to stop)\n";
    int x;
    while(1) {
        cin >> x;
        if(x == -1) {
            break;
        }
        faulty[x]++;
    }
}

void bfs(int src, int dst) {
    int n = gp.size();
    vector<bool> visited(n, false);
    vector<int> distance(n, -1);
    vector<int> parent(n, -1);
    queue<int> q;
    
    // Check if source or destination is faulty
    if(faulty.count(src) || faulty.count(dst)) {
        cout << "Error: Source or destination is a faulty node.\n";
        return;
    }
    
    // BFS algorithm
    q.push(src);
    visited[src] = true;
    distance[src] = 0;
    
    while(!q.empty()) {
        int curr = q.front();
        q.pop();
        
        if(curr == dst) {
            break;
        }
        
        for(auto neighbor : gp[curr]) {
            if(faulty.count(neighbor) == 0 && !visited[neighbor]) {
                visited[neighbor] = true;
                distance[neighbor] = distance[curr] + 1;
                parent[neighbor] = curr;
                q.push(neighbor);
            }
        }
    }
    
    // Print result
    if(distance[dst] == -1) {
        cout << "No path found from " << src << " to " << dst << "\n";
    } else {
        cout << "Total distance: " << distance[dst] << "\n";
        
        // Reconstruct path
        vector<int> path;
        for(int at = dst; at != -1; at = parent[at]) {
            path.push_back(at);
        }
        reverse(path.begin(), path.end());
        
        cout << "Path taken: ";
        for(size_t i = 0; i < path.size(); i++) {
            cout << path[i];
            if(i < path.size() - 1) {
                cout << "->";
            }
        }
        cout << "\n";
    }
}

int main() {
    // ios_base::sync_with_stdio(false);
    // cin.tie(NULL);
    int test = 1;
    while(test--) {
        solve();
    }
    return 0;
}

void solve() {
    int n, m;
    cout << "Enter grid dimensions (rows columns): \n";
    cin >> n >> m;
    
    init(n, m);
    check(n, m);
    
    add_faulty();
    
    cout << "Enter start and end node: ";
    int st, ed;
    cin >> st >> ed;
    
    bfs(st, ed);
}