import math

def minimax(depth, node_index, maximizing, values, alpha, beta):
    if depth == 2:  # leaf nodes
        return values[node_index]

    if maximizing:
        best = -math.inf
        for i in range(2):
            val = minimax(depth+1, node_index*2+i, False, values, alpha, beta)
            best = max(best, val)
            alpha = max(alpha, best)
            if beta <= alpha:
                break
        return best
    else:
        best = math.inf
        for i in range(2):
            val = minimax(depth+1, node_index*2+i, True, values, alpha, beta)
            best = min(best, val)
            beta = min(beta, best)
            if beta <= alpha:
                break
        return best

values = [3, 5, 2, 9, 12, 5, 23, 23]
print("MiniMax Value:", minimax(0, 0, True, values, -math.inf, math.inf))
