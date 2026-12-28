---
id: contract-202d16c0-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x202d16c018d31d60fe179a67901444565e0f0cc7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x594a7173a8576611eedde5c4dac93a6e14d56b05"
value:
  usd: 940
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: no-upgradeto
  selector: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: delegatecall
  bytecode: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  has: "7360daa9cd54680a6515c6fceed0974ed08c904ca6635b4ef70b90"
  says: "the code's only DELEGATECALL goes to a library at an address fixed in the code, 0x60daa9cd54680a6515c6fceed0974ed08c904ca6"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  data: "0x3ccfd60b"
  from: "0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9"
  override:
    "0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  data: "0x3ccfd60b"
  from: "0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9"
  is: 26
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9"
  is: 437
  says: "the address is player 437 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 437
  is:
  - 28098731520191720
  - 5786370480929450
  - 0
  says: "player 437 has 0.0339 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  is: 596094752344549472
  says: "the game holds 0.5961 ETH"
  for:
  - whose
- id: admin-id
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x594a7173a8576611eedde5c4dac93a6e14d56b05"
  is: 1
  says: "the game's admin is player 1 of this game"
  for:
  - whose
- id: admin-vaults
  call: "0x202d16c018d31d60fe179a67901444565e0f0cc7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 9751802482282373
  - 2331150000000000
  says: "the admin's vaults hold 0.0121 ETH"
  for:
  - whose
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and is the only payout of a player's vaults by the bytecode's ETH sends; whose is mixed from the operator's own vaults."
  claims: "450e611dae2c65c9923d27347f5402e94973da5f3c4034dcac88563de7886bf0"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x202d16c018d31d60fe179a67901444565e0f0cc7#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 437](https://etherscan.io/address/0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9) can withdraw its 0.0339 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 437 (0x8b3aea8ecacc28a0e75236a6d012c54136c17ed9), which has no code and has sent 26 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0339 ETH.
- Upgradeability: the scaffold left it open because of a 0xf4 byte. The code's only DELEGATECALL goes to a library whose address, 0x60daa9cd54680a6515c6fceed0974ed08c904ca6, is fixed in the code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 42 players, 20 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. No function lets an owner take the balance.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share of new ETH or of a round's pot. Its one DELEGATECALL goes to a key-price library fixed in the code, which writes no storage and makes no call. The code has no SELFDESTRUCT.
- Whose: the game's admin, 0x594a7173a8576611eedde5c4dac93a6e14d56b05, is player 1; its vaults hold 0.0121 ETH, 2.0% of the 0.5961 ETH held, so mixed. The fee account the code pays holds no vault.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults. `whose` users to mixed, by the admin's own vaults.
