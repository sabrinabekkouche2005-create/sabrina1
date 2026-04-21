-- DuelScript.lua
-- Placez ce script dans un objet dans votre jeu (comme une partie)

local DuelArea = script.Parent -- La zone où le duel se déroule (par exemple, un Part)

local PlayersInDuel = {} -- Table pour stocker les joueurs en duel
local DuelActive = false

-- Fonction pour démarrer un duel
function StartDuel(player1, player2)
    if DuelActive then
        print("Un duel est déjà en cours.")
        return
    end
    
    DuelActive = true
    PlayersInDuel[player1] = true
    PlayersInDuel[player2] = true
    
    print("Duel commencé entre " .. player1.Name .. " et " .. player2.Name)
    
    -- Vous pouvez ajouter des règles ici, comme désactiver les autres joueurs
    -- ou limiter les mouvements dans la zone de duel.
end

-- Fonction pour terminer un duel
function EndDuel()
    DuelActive = false
    PlayersInDuel = {}
    print("Duel terminé.")
end

-- Exemple : détecter quand deux joueurs entrent dans la zone de duel
DuelArea.Touched:Connect(function(hit)
    local player1 = game.Players:GetPlayerFromCharacter(hit.Parent)
    local player2 = nil
    
    if player1 then
        -- Trouver un autre joueur dans la zone
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= player1 and player.Character and player.Character:IsDescendantOf(DuelArea) then
                player2 = player
                break
            end
        end
        
        if player2 then
            StartDuel(player1, player2)
        end
    end
end)
