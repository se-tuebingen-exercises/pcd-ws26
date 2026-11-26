{-# LANGUAGE BlockArguments #-}

import Control.Concurrent
import Control.Concurrent.STM
import Control.Concurrent.STM.TArray
import Control.Monad
import Data.Array.MArray
import System.Random

accountCount :: Int
accountCount = 100

transfer :: TArray Int Int -> Int -> Int -> Int -> STM ()
transfer accounts amount source target = do
  error "TODO transfer"

waitGroupAdd :: TVar Int -> IO ()
waitGroupAdd counter = atomically do
  modifyTVar counter (+1)

waitGroupDone :: TVar Int -> IO ()
waitGroupDone counter = atomically do
  modifyTVar counter (subtract 1)

waitGroupWait :: TVar Int -> IO ()
waitGroupWait counter = atomically do
  error "TODO waitGroupWait"

main :: IO ()
main = do
  accounts <- atomically (newArray (0, accountCount - 1) 1000)
  counter <- newTVarIO 0

  replicateM_ 100000 do
    source <- randomRIO (0, accountCount - 1)
    target <- randomRIO (0, accountCount - 1)
    amount <- randomRIO (0, 99)

    waitGroupAdd counter
    forkIO do
      atomically do
        transfer accounts amount source target
      waitGroupDone counter

    waitGroupAdd counter
    forkIO do
      atomically do
        transfer accounts amount target source
      waitGroupDone counter

  waitGroupWait counter

  balances <- atomically do
    mapM (readArray accounts) [0 .. accountCount - 1]

  putStrLn ("Total: " ++ show (sum balances))

