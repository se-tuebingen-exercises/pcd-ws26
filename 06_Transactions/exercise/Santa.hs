{-# LANGUAGE BlockArguments #-}
import Control.Concurrent
import Control.Concurrent.STM
import Control.Monad
import System.Random

data Event = Reindeer | Elves

main :: IO ()
main = do
  waitingReindeer <- newTVarIO []
  waitingElves <- newTVarIO []

  replicateM_ 9 do
    forkIO do
      reindeer <- newEmptyTMVarIO
      forever do
        delay <- randomRIO (1000000, 5000000)
        threadDelay delay
        atomically (modifyTVar waitingReindeer (reindeer :))
        atomically (takeTMVar reindeer)

  replicateM_ 10 do
    forkIO do
      error "TODO elf"

  forever do
    event <- atomically do
      error "TODO santa claus"
    case event of
      Reindeer -> do
        putStrLn "Reindeer"
        threadDelay 2000000
      Elves -> do
        putStrLn "Elves"
        threadDelay 1000000

