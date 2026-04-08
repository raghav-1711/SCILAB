clear;
clc;

NameOfNetwork = "Hybrid Topology (Bus + Star + Mesh)";
NumberOfNodes = 25;

StartNodesOfEdge = [1 2 3 4 5 6 7 9 9 9 9 9 9 9 17 17 17 17 18 18 18 19 19 20 21 22 23 24 8 16];

EndingNodesOfEdge = [2 3 4 5 6 7 8 10 11 12 13 14 15 16 18 19 20 21 19 20 21 20 21 21 22 23 24 25 9 17];



XCoordinatesOfNodes = [100 200 300 400 500 600 700 800 550 600 650 600 550 500 450 500 1000 900 1100 950 1050 1000 900 1100 1000];

YCoordinatesOfNodes = [500 500 500 500 500 500 500 500 600 650 600 550 500 550 600 650 500 600 600 700 700 800 800 800 900];

TopologyGraph = NL_G_MakeGraph(NameOfNetwork,NumberOfNodes,EndingNodesOfEdge,StartNodesOfEdge,XCoordinatesOfNodes,YCoordinatesOfNodes);

NL_G_ShowGraph(TopologyGraph,1);
NL_G_ShowGraphNE(TopologyGraph,2);

[go,f] = NL_G_HighlightNodes(TopologyGraph,1:25,5,8,20,3);

Degrees = zeros(1,NumberOfNodes);
for i=1:length(StartNodesOfEdge)
    Degrees(StartNodesOfEdge(i)) = Degrees(StartNodesOfEdge(i)) + 1;
    Degrees(EndingNodesOfEdge(i)) = Degrees(EndingNodesOfEdge(i)) + 1;
end

disp("Node    Number of Edges");
for i=1:NumberOfNodes
    disp(string(i) + "        " + string(Degrees(i)));
end

[maxDeg,nodeMax] = max(Degrees);
disp("Node with maximum edges:");
disp(nodeMax);
disp("Maximum number of edges:");
disp(maxDeg);

[TotalNodes,TotalEdges] = NL_G_GraphSize(TopologyGraph);
disp("Total number of nodes:");
disp(TotalNodes);
disp("Total number of edges:");
disp(TotalEdges);
