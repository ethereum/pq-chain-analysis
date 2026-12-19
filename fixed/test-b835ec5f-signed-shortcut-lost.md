---
id: test-b835ec5f-signed-shortcut-lost
format: 2
title: TEST token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  name: TEST
  code: verified
  code_url: https://etherscan.io/address/0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9#code
  copies: 3
  family: cf96c3fa328de77dd259a8b1c15a7345
  upgradeable: 'no'
  admin: '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use a direct approve call instead of permit before the holding account moves to real code.
evidence_level: source
checks:
- id: name
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: name()(string)
  is: TEST
  says: the token's name on chain is TEST
  for:
  - name
  - what
- id: permit-fn
  selector: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-signer
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  data: '0xd505accf000000000000000000000000a7cea1f768b7b428205e28ec5ef2994fcdf0e4a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b67c28531f4285d702550725507545cc1b7c8fb6c89f3df0e5d58e670219511a80e67d26ec697bb85be552f69b86621ade4f10e299c8adf9bbeaf03f663334914'
  reverts_with: '0x4b800e46000000000000000000000000805e4416a9c0075fe6c9db2bbcdfe796cc1ae65d000000000000000000000000a7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  says: 'a permit for the owner signed by another key reverts with ERC2612InvalidSigner: the recovered address must
    be the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  is: true
  says: the holder can set an allowance by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: owner()(address)
  is: '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  says: the owner is the deployer account
  for:
  - what
  - whose
- id: owner-balance
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  is: '10000000000000000000000000000'
  says: the owner holds 10,000,000,000 tokens
  for:
  - what
  - whose
- id: supply
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the total supply equals the owner's balance
  for:
  - what
  - whose
- id: locked
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  data: '0xcf309012'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the transfer-lock flag is set at the block
  for:
  - what
- id: owner-allowed-sender
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: allowedSenders(address)(bool)
  args:
  - '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  is: true
  says: the owner is on the allowed-sender list that bypasses the transfer lock
  for:
  - what
- id: owner-transfer-ok
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  is: true
  says: a transfer from the owner succeeds at the block
  for:
  - what
- id: other-transfer-locked
  call: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xa7cea1f768b7b428205e28ec5ef2994fcdf0e4a7'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Token transfer is locked
  says: a transfer from a sender not on the list reverts with the lock
  for:
  - what
- id: permit-src
  source: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 135
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock-rule
  source: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  file: src/TEST.sol
  line: 66
  has: '!locked || from == address(0) || allowedSenders[from] || allowedReceivers[to]'
  says: while locked, transfers pass only from allowed senders or to allowed receivers
  for:
  - what
- id: owner-listed-ctor
  source: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  file: src/TEST.sol
  line: 37
  has: allowedSenders[msg.sender] = true;
  says: the deployer is an allowed sender from construction
  for:
  - what
- id: name-src
  source: '0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9'
  file: src/TEST.sol
  line: 32
  has: ERC20("TEST", "TEST")
  says: the verified source names the token TEST
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b835ec5f-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xb835ec5f is the TEST token (source verified on Blockscout after the dossier was built; name
    TEST on chain): OpenZeppelin ERC20Permit recovers the holder with ECDSA and has no ERC-1271 path, so a holder
    whose account takes real code loses permit; approve by direct call stays open. Its owner and deployer holds
    the whole supply; transfers are locked except for allow-listed senders and receivers, the owner among them.
    PQ-19, INFORMATIONAL (re-rated from LOW). First draft judged from bytecode; a refuter showed the transfer lock
    exempts the owner, and the row was redone from the verified source with that correction. The redo''s refuter
    agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA only and reverts unless signer==holder (ERC20Permit.sol:61-63) with no 1271 selector, while approve (ERC20.sol:132) sets the same allowance directly: PQ-19 fits"
  claims: "907f3455e572e99bef194ee38ee2fe3eb7b310c5f1ce82995b18e9d36e922b9f"
related: []
---

## What happens

This TEST token lets a holder approve a spender by signed permit or by approve. Its owner holds all tokens; transfers are locked except from allow-listed senders, the owner among them, or to allow-listed receivers. A holder whose account takes real code loses permit; a 7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9#code) recovers the signer with ECDSA and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb835ec5f65b3965cbd4e8d4d305fa6e8aa21aed9#code) called by the holder sets an allowance without a signature.

## Reviewer notes

### Mechanism

TEST (src/TEST.sol) is an OpenZeppelin 5 ERC20Permit with an owner, allowed-sender and allowed-receiver lists and a transfer lock. permit (ERC20Permit.sol, lines 44-67) recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals the holder named in the call; there is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code has no signed path, while a delegated account still recovers. approve (ERC20.sol, lines 132-136) lets the holder set an allowance directly. _update (TEST.sol, lines 64-69) blocks transfers while locked unless the sender or the receiver is allow-listed; the constructor lists the deployer (line 37) and mints it the supply (line 50); the owner can lift the lock once with unlock (lines 75-79).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a gas-fixed recovery or a rated issue: nothing here fails under EIP-8151 unless a holder moves its account to real code; the scan lists no replays for this family.
- Ruled out: other holders: the owner's balance equals the total supply at the block, so the owner is the only holder.
- Ruled out: copies: the family has 3 addresses; this card covers this address only, whose token name and symbol are TEST.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
