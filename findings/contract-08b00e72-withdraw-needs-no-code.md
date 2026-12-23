---
id: contract-08b00e72-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their balance"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  name: "SuperGod"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x08b00e7250981ad94bbe00ebad8dda560142b8b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1408
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code, caller-code-override and reload-gated; the runtime code's only other value sends go to the PlayerBook and to slot-0/slot-1 fee addresses, never to a player."
  claims: "9e763cf1df1a9861e83a9eb9c99a61e37b4664d749494d84c08fb2b878c05d3e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "b53f28f2426cffb2c6e3638b7bcd0248b7fff3c11dd277b7bf16bf2718c13297"
related: []
checks:
- id: "name"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  fn: "name()(string)"
  is: "SuperGod"
  says: "the contract answers the name SuperGod"
  for:
  - "name"
  - "notes"
- id: "gate-reason"
  bytecode: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player-vaults"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 11426172780981588
  - 0
  - 7600000000000
  says: "player 1 has 0.0114 ETH in its vaults"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  data: "0x3ccfd60b"
  from: "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108"
  is: "0x"
  says: "withdraw called from player 1, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108"
  is: "empty"
  says: "player 1 has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108"
  is: 3
  says: "player 1's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  data: "0x3ccfd60b"
  from: "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108"
  override:
    "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "code-size"
  bytecode: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  has: "5b50803b801561171f57"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "player-id"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - "evidence-2"
  - "notes"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  is: 900437732752205648
  says: "the contract holds 0.9004 ETH"
  for:
  - "notes"
- id: "reload-gated"
  call: "0x08b00e7250981ad94bbe00ebad8dda560142b8b6"
  data: "0x349cdcac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108"
  override:
    "0x7a7682262850103a43f0c5fdec16eeb5bdbbe108":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "reLoadXid, which spends a player's vaults, refuses the same account once it has code"
  for:
  - "what"
  - "justification"
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6043606051116100b0577f63066434000000000000000000000000000000000000000000000000000000006101005260605161010452600061020052600061022052600061024052606061020060246101007308b00e7250981ad94bbe00ebad8dda560142b8b65afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000ae666c8a3934e37'
  says: 'a loop over all 67 player ids: 24 have vaults, 0.7854 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0x08b00e7250981ad94bbe00ebad8dda560142b8b6'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000028980b29c0ad540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006e9834ce000'
  says: player 1 is 0x7a768226, whose vaults add up to 0.0114 ETH
  for:
  - whose
  - notes
- id: operator-1-book
  call: '0xbd386b1e12bed649787c398ea059d70486280d5c'
  data: '0x10f01eba0000000000000000000000007a7682262850103a43f0c5fdec16eeb5bdbbe108'
  at: 6311397
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x7a768226 is player 1 from the block that created the player book
  for:
  - whose
  - notes
- id: operator-2
  call: '0x08b00e7250981ad94bbe00ebad8dda560142b8b6'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000000000000000000000000000022675daa27303a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 2 is 0xd59225da, whose vaults add up to 0.0097 ETH
  for:
  - whose
  - notes
- id: operator-2-book
  call: '0xbd386b1e12bed649787c398ea059d70486280d5c'
  data: '0x10f01eba000000000000000000000000d59225da5dc729ff1484e966b52622d9d98b76e3'
  at: 6311397
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 0xd59225da is player 2 from the block that created the player book
  for:
  - whose
  - notes
- id: operator-4
  call: '0x08b00e7250981ad94bbe00ebad8dda560142b8b6'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000004'
  is: '0x0000000000000000000000000000000000000000000000000133b9f49c728e2f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 4 is 0x9c128737, whose vaults add up to 0.0866 ETH
  for:
  - whose
  - notes
- id: operator-4-book
  call: '0xbd386b1e12bed649787c398ea059d70486280d5c'
  data: '0x10f01eba0000000000000000000000009c128737ef100b2538bc888047248377661598ac'
  at: 6311397
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: 0x9c128737 is player 4 from the block that created the player book
  for:
  - whose
  - notes
- id: operator-5
  call: '0x08b00e7250981ad94bbe00ebad8dda560142b8b6'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000000000000000000000000000000040e0f1d716ab0f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 5 is 0xdfabde4b, whose vaults add up to 0.0183 ETH
  for:
  - whose
  - notes
- id: operator-5-book
  call: '0xbd386b1e12bed649787c398ea059d70486280d5c'
  data: '0x10f01eba000000000000000000000000dfabde4bb2b4c99ce515f177a614681ef81be54c'
  at: 6311397
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: 0xdfabde4b is player 5 from the block that created the player book
  for:
  - whose
  - notes
---


## What happens

SuperGod is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and no other function pays the player's vaults.

## Evidence

- The [runtime code](https://etherscan.io/address/0x08b00e7250981ad94bbe00ebad8dda560142b8b6#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x7a7682262850103a43f0c5fdec16eeb5bdbbe108) succeeds with 0.0114 ETH in its vault; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored player vaults and zeroes them. The other ETH sends pay the PlayerBook and the game's fee addresses, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 1 (no code, 3 transactions) it succeeds; with a state override that gives player 1 one byte of code it reverts with the same reason. getPlayerVaults(1) gives 0.0114 ETH. The contract holds 0.9004 ETH.
- Whose: the operator's own accounts, registered as the player book was created: player 1 (0x7a768226, 0.0114 ETH), player 2 (0xd59225da, 0.0097 ETH), player 4 (0x9c128737, 0.0866 ETH), player 5 (0xdfabde4b, 0.0183 ETH). Together 0.1260 ETH, 14.0% of the 0.9004 ETH held, so mixed. All 67 player ids were read.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): code-size, player-id, balance and reLoadXid checks added; unchecked scan count and helper-contract wording replaced.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 24 players owed 0.78542820 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
