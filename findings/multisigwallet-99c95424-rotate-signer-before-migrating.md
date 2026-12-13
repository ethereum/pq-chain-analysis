---
id: multisigwallet-99c95424-rotate-signer-before-migrating
format: 2
title: Wallet owners must replace their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Owner signatures count until an owner's account takes real code; two owners can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  name: MultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner's key, through a change two owners sign, before that owner's account moves to real code.
evidence_level: bytecode
checks:
- id: notowner
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  data: '0xde7a837c00000000000000000000000099c9542413a100bc5a4fbc787ea81b6b47e5a28f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002449060cf300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: execute with two signatures from a key that is not an owner reverts with error 0x815e1d64 at the owner check
  for:
  - evidence-1
  - justification
  - what
- id: toofew
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  data: '0xde7a837c00000000000000000000000099c9542413a100bc5a4fbc787ea81b6b47e5a28f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002449060cf300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe246dc63'
  says: execute with one signature, below the threshold, reverts with error 0xe246dc63
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: threshold()(uint256)
  is: 2
  says: two signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  data: '0x0db02622'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner count (selector 0x0db02622, incremented by executeAddOwner) is 3
  for:
  - evidence-2
  - what
- id: own1
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: isOwner(address)(bool)
  args:
  - '0x68a0e10d7fd1a1c65342e7c10d00bc1cd98d2028'
  is: true
  says: 0x68a0e10d is an owner
  for:
  - evidence-2
  - whose
- id: own2
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: isOwner(address)(bool)
  args:
  - '0x3bced9c923c6ed6c9527927e63db132238602076'
  is: true
  says: 0x3bced9c9 is an owner
  for:
  - evidence-2
  - whose
- id: own3
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: isOwner(address)(bool)
  args:
  - '0x887e46bf6a6b9222d82cd709ebf679009655a680'
  is: true
  says: 0x887e46bf is an owner
  for:
  - evidence-2
  - whose
- id: eoa1
  code: '0x68a0e10d7fd1a1c65342e7c10d00bc1cd98d2028'
  is: empty
  says: owner 0x68a0e10d has no code
  for:
  - evidence-2
- id: eoa2
  code: '0x3bced9c923c6ed6c9527927e63db132238602076'
  is: empty
  says: owner 0x3bced9c9 has no code
  for:
  - evidence-2
- id: eoa3
  code: '0x887e46bf6a6b9222d82cd709ebf679009655a680'
  is: empty
  says: owner 0x887e46bf has no code
  for:
  - evidence-2
- id: added
  logs: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  topic: '0x994a936646fe87ffe4f1e469d3d6aa417d6b855598397f323de5b449f765f0c3'
  from: 22765883
  to: 22765883
  count: 3
  says: the deployment block holds three OwnerAdded events of this wallet
  for:
  - evidence-2
- id: deploy
  tx: '0xc600e9963ea87ba0068c32f55f141892c45a9e2c1f02c0fefc4aee581d78d397'
  ok: true
  says: the transaction that deployed the wallet and added its three owners succeeded
  for:
  - evidence-2
- id: no1271
  selector: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271l
  selector: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - what
- id: addself
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: executeAddOwner(address)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  is: true
  says: executeAddOwner adds an owner when the wallet calls itself
  for:
  - action
  - justification
- id: remself
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: executeRemoveOwner(address)(bool)
  args:
  - '0x68a0e10d7fd1a1c65342e7c10d00bc1cd98d2028'
  from: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  is: true
  says: executeRemoveOwner removes an owner when the wallet calls itself
  for:
  - action
- id: addother
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: executeAddOwner(address)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x30cd7471'
  says: executeAddOwner refuses any caller but the wallet itself
  for:
  - action
  - justification
- id: signedadd
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  data: '0x1a59179d00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: the signed owner function 0x1a59179d (an address, a deadline, signatures) runs the same owner check
  for:
  - action
  - justification
- id: signedrem
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  data: '0xc9e85d4000000000000000000000000068a0e10d7fd1a1c65342e7c10d00bc1cd98d2028000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: the signed owner function 0xc9e85d40 (an address, a deadline, signatures) runs the same owner check
  for:
  - action
- id: nonce
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: nonce()(uint256)
  is: 0
  says: the wallet's signed-call nonce is 0
  for:
  - what
- id: paused
  call: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  fn: paused()(bool)
  is: false
  says: the wallet is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  is: 1000000000000000
  says: the wallet holds 0.001 ETH
  for:
  - what
  - whose
- id: name-src
  source: '0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f'
  file: contracts/MultiSig/MultiSigWallet.sol
  line: 24
  has: contract MultiSigWallet is ReentrancyGuard, Pausable, EIP712 {
  says: the verified source names the contract MultiSigWallet
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99c95424, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with the reader''s correction. MultiSigWallet 0x99c95424 is a 2-of-3 multisig that checks each
    signer with ecrecover against its stored owners in ascending order (all gas, no ERC-1271 or code-size branch,
    no direct owner path); owners are added or removed only by the wallet calling itself with two owner signatures,
    so each owner should be replaced that way before its account takes real code: PQ-17 migration notice, INFORMATIONAL.
    The three owners have no code; it holds 0.001 ETH. The refuter agreed. Its source was verified after the card
    was written, and the card check rejected the ''unverified'' wording; the reader replaced it and filled contract.name
    from the verified line 24.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers each signature and requires isOwner (MultiSigWallet.sol:273-274); owners are EOAs, threshold 2, owners change only via signed self-call; no ERC-1271"
  claims: "948f913bd39c165b8abbc5136e30a164503fffa74cab5a14e42a66963a9b5a47"
related: []
---

## What happens

This multisig wallet runs a call when two of its three owners sign it with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds 0.001 ETH and its nonce is 0.

## Evidence

- [The verified source](https://etherscan.io/address/0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f#code) recovers each signature and reverts unless at least two stored owners sign.
- [The deployment](https://etherscan.io/tx/0xc600e9963ea87ba0068c32f55f141892c45a9e2c1f02c0fefc4aee581d78d397) set three owners, all plain accounts at the block.

## Reviewer notes

### Mechanism

Verified source MultiSigWallet (contracts/MultiSig/MultiSigWallet.sol), read with the disassembly and calls at the block. execute (0xde7a837c: target, value, data, a flag, a token, a deadline, a nonce, signatures) checks the deadline, requires at least threshold signatures (slot 5, low 128 bits; 2), builds an EIP-712 digest, and for each signature recovers the signer with the ecrecover precompile (OpenZeppelin ECDSA shape, all gas forwarded), requires owners[signer] (mapping at slot 4) else reverts 0x815e1d64, and requires strictly increasing signers. It then transfers a token within a per-token limit, or calls the target with value and data. unPause (0xb8764830) runs the same loop. The owner functions executeAddOwner, executeRemoveOwner and executeChangeThreshold require msg.sender to be the wallet itself (error 0x30cd7471), so owners change through a signed call to the wallet: execute with the wallet as target, or the signed helpers 0x1a59179d and 0xc9e85d40, which take an address and reach the same owner check. Three owners were added at deployment (block 22,765,883); the owner count is still 3, the threshold 2, the nonce 0, and the wallet is not paused. Under EIP-8151 an owner whose account has real code recovers nothing, so its signature fails; the other two still meet the threshold, and if two migrate unprepared the threshold can no longer be met.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: neither isValidSignature selector is in the code, and the only STATICCALL is the recovery.
- Ruled out: A fixed gas amount for the recovery: the STATICCALL forwards GAS, so not a fixed-gas issue.
- Ruled out: A direct path for owners: the only CALLER comparisons are msg.sender == the wallet itself (owner, threshold, limit and pause setters) and the sender read for the Paused and Unpaused events.
- Ruled out: A copy elsewhere: the dossier lists no other address with this code.
- Ruled out: Activity: no call in the 90 days to the block and nonce 0, so no signed call has been used yet as far as the nonce shows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
