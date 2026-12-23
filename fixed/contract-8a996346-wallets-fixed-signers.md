---
id: contract-8a996346-wallets-fixed-signers
format: 2
title: Two-of-three spend wallet locks once two of its fixed owners take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing replaces an owner; funds must move out before a second of its three owners takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  code: decompiled
  code_url: code/0xc1eb652889732907420adb39143d5af7cf3f79f58df2c09380735a273babaa39.sol
  copies: 19
  family: d4fab19c3ed1c56c9f27e9c8d7439b3b
  upgradeable: 'no'
value:
  usd: 22584
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move this wallet's funds to a wallet with replaceable signers before two of its three owners' accounts take
  real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  has: 608060405260043610610078576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630924990c146100c857806354fd4d5014610187578063843b1a09146101b25780638a64e428146101dd578063b6ef7f6514610250578063d4c4cf60146102ef575b
  says: the dispatcher lists six functions; none writes a new owner
  for:
  - notes
- id: spend
  bytecode: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  has: 63b6ef7f65
  says: the dispatcher has a selector 0xb6ef7f65, the ETH spend, which takes two (v, r, s) signatures per the decompiled
    read
  for:
  - what
- id: spenderc20
  bytecode: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  has: 630924990c
  says: the dispatcher has a selector 0x0924990c, the token spend, which also takes two signatures per the decompiled
    read
  for:
  - what
- id: spendnonce
  call: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  fn: spendNonce()(uint256)
  is: '5621'
  says: the wallet has processed 5621 signed spends
  for:
  - action
  - justification
- id: owner1
  storage: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  slot: '0x254d8abaabfe82bea89bb81ee4abcda55b1a276538b52eeadfd28d22ae5a3336'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x7f3533378208dc33c6075a44c668ae7165ecc502 (the signer seen 5621 times in real spends) is a stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner2
  storage: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  slot: '0x112f938bc6338a03b6e1085e82233728b04362af11156208cad9901543f00a10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xf4150c9cc1d4aebfaff5faa504a25fd922ed2fa9 (the other signer seen 5621 times) is a stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c1
  code: '0x7f3533378208dc33c6075a44c668ae7165ecc502'
  is: empty
  says: signer 1 holds no code
  for:
  - evidence-2
- id: c2
  code: '0xf4150c9cc1d4aebfaff5faa504a25fd922ed2fa9'
  is: empty
  says: signer 2 holds no code
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  is: '12514803568611462731'
  says: the wallet holds 12.51 ETH
  for:
  - evidence-2
- id: tx1
  tx: '0x9ad622d70b68aec9c2e0c1757491beab5851c0480ec296070e5c520e9fedba3b'
  to: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  ok: true
  says: a real spend on this wallet succeeded
  for:
  - evidence-1
- id: no1271a
  selector: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271b
  selector: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: owner3
  storage: '0x8a996346c16619398c1f229c55c65aa7a84e77c8'
  slot: '0xe196998bf2a628014d1c2b6ca0475012523fa1f01a5e5371a8404ec4824f7ff2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x79b214709bdae02f2c344870a8a409b2d331dfcc, the third owner the constructor took, is flagged as an owner
  for:
  - action
  - justification
  - what
- id: c3
  code: '0x79b214709bdae02f2c344870a8a409b2d331dfcc'
  is: empty
  says: the third owner holds no code
  for:
  - evidence-2
- id: deploy
  tx: '0xa15fa0ec0ec2746b8db767ab70fc1e83ac14b49743a04bf6e105ce343b995d25'
  ok: true
  says: the deployment, whose constructor arguments are the three owners, succeeded
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-8a996346, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified spend wallet (12.5 ETH): spend and spendERC20 need two distinct owners'' ECDSA signatures;
    its deployment set three owners, all flagged at the block (the third, 0x79b21470, was missed in the first round
    and found by the PR #35 verifier), so it is 2-of-3 and locks once two owners take real code. spendNonce is one
    global counter. No setter, no caller path, no ERC-1271. Re-rated HIGH to INFORMATIONAL, PQ-17; the reader corrected
    the card.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays an ETH or token transfer once two different owners of its three fixed owners sign it with ECDSA. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two owners taking real code lock it.

## Evidence

- [A real spend](https://etherscan.io/tx/0x9ad622d70b68aec9c2e0c1757491beab5851c0480ec296070e5c520e9fedba3b) on this wallet recovered two of its stored owners.
- [The wallet](https://etherscan.io/address/0x8a996346c16619398c1f229c55c65aa7a84e77c8) holds 12.5 ETH; [its deployment](https://etherscan.io/tx/0xa15fa0ec0ec2746b8db767ab70fc1e83ac14b49743a04bf6e105ce343b995d25) set three owners, none holding code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (the decompiler's flow is unreliable here, but its storage slots and the revert count match). spendNonce() (slot 1, 0x15f5 = 5621 at the block) is one global counter of signed spends. The spend functions recover two ECDSA signatures over a hash of the recipient, amount, token and nonce, requiring two distinct recovered addresses, each flagged in the owner mapping at slot 0, then forward all remaining gas to the recovery and to the ETH transfer or ERC20 call. The constructor (deployment 0xa15fa0ec) takes three owners and flags all three; the reader read the three flags at the block (owner 0x79b21470 was missed in the first round and found by the PR verifier). The owner flags are written once and no function in the dispatcher (spendNonce, spend, spendERC20, two hashing helpers and a version read) sets them again.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: a direct-call path for a signer: the dispatcher has a CALLER read only at the top (used to build the EIP-712-style domain hash, not to authorise a spend); the recovered signatures are what is checked.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a function that replaces a signer: the only SSTOREs bump spendNonce; no owner-flag write exists outside deployment.
- Ruled out: an upgrade: no proxy and no DELEGATECALL in the runtime.
- Ruled out: a fixed gas amount for the recovery: all three CALLs take GAS, forwarding all remaining gas.
- Ruled out: that this card speaks for the 18 other addresses with this code: each has its own signers and balance; the replayed spend went to this address itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
