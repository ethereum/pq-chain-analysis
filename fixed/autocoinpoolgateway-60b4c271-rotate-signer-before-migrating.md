---
id: autocoinpoolgateway-60b4c271-rotate-signer-before-migrating
format: 2
title: Pool gateway's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace that key beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  name: AutoCoinPoolGateway
  code: bytecode
  code_url: https://etherscan.io/address/0x60b4c271eed9f03f2a37796ca97387f87e97ce89#code
  copies: 2
  family: ba7aa6a48a60325cb99df65ee05d897e
  upgradeable: 'no'
  admin: '0x81195bf094dfc181c1b2edd603249f40dbbf9f73'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 411
impact: liveness
action: Add a new signer and remove the old one with updateSigners before the current signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: inset
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 5f52600f60205260405f2054614a10575b600190920191614958
  says: a recovered address counts only if it is in the signer set index (mapping slot 0x0f)
  for:
  - evidence-1
  - justification
  - what
- id: thresh
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 5b601154908115612827575f9060425f91614921615569565b
  says: the signature routine reads the threshold from slot 0x11 and builds the EIP-712 digest
  for:
  - evidence-1
  - what
- id: callsig
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: '61490956'
  says: the signed operation jumps to the signature routine
  for:
  - what
- id: agent
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 5260405f206004355f5260205273ffffffffffffffffffffffffffffffffffffffff60405f205416803314908115916117e657
  says: the signed operation requires the caller to be the agent stored for the position's owner and token
  for:
  - what
- id: no1271
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: upd
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 5b346101df576138ff36613c48565b9161390861418a565b
  says: updateSigners starts with the owner check at 0x418a
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff6002541633036141ab57565b7f118cdaa7
  says: the check at 0x418a reverts unless the caller is the owner stored in slot 2
  for:
  - notes
- id: add
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 16614f6856
  says: updateSigners adds addresses to the signer set
  for:
  - action
- id: remove
  bytecode: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  has: 16614a6856
  says: updateSigners removes addresses from the signer set
  for:
  - action
- id: sel
  selector: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  fn: updateSigners(address[],bool)
  says: the contract has updateSigners
  for:
  - notes
- id: signers
  call: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  fn: getSigners()(address[])
  is:
  - '0x5fc3e4a0323493cfd696177eca090cbff122c7b4'
  says: the signer set holds one key
  for:
  - evidence-2
  - what
- id: thr1
  call: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  fn: threshold()(uint256)
  is: 1
  says: one signature is enough
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x5fc3e4a0323493cfd696177eca090cbff122c7b4'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: owner
  call: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  fn: owner()(address)
  is: '0x81195bf094dfc181c1b2edd603249f40dbbf9f73'
  says: the owner who can call updateSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x81195bf094dfc181c1b2edd603249f40dbbf9f73'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x81195bf094dfc181c1b2edd603249f40dbbf9f73'
  is: 18
  says: the owner's key has sent transactions
  for:
  - notes
- id: paused
  call: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: npm
  call: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  fn: nonfungiblePositionManager()(address)
  is: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  says: the positions are Uniswap V3 position NFTs
  for:
  - what
- id: domain
  call: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000060b4c271eed9f03f2a37796ca97387f87e97ce890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000134175746f436f696e506f6f6c4761746577617900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: eip712Domain() names the contract AutoCoinPoolGateway
  for:
  - name
- id: txok
  tx: '0xdf27e5a3538daa24321a2744e3bffbb067a4fe65f0d70008a781b544b1dcdcc9'
  to: '0x60b4c271eed9f03f2a37796ca97387f87e97ce89'
  ok: true
  says: a signed operation (selector 0xfd0fb6af) succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60b4c271, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AutoCoinPoolGateway (unverified): an agent''s signed operation on a Uniswap V3 position needs a signature
    from the stored signer set (one codeless key, threshold 1); the live owner can replace it with updateSigners.
    INFORMATIONAL PQ-17, candidate from bytecode. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover counted only for the signer set with no ERC-1271; node shows one signer, threshold 1, owner-only updateSigners by a live EOA owner"
  claims: "fb6772cf6761505c946fbf764cfe1a307b214afd687261a644bbd3003880f155"
related: []
---

## What happens

This gateway accepts an agent's signed operation on a Uniswap V3 position only with a signature from its stored signer set, which holds one key. If that key's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract code](https://etherscan.io/address/0x60b4c271eed9f03f2a37796ca97387f87e97ce89#code) recovers each signature with ecrecover and counts it only if the address is in the stored signer set.
- The [signer set](https://etherscan.io/address/0x60b4c271eed9f03f2a37796ca97387f87e97ce89#readContract) holds one key, the threshold is 1, and updateSigners is owner-only.
- A [signed operation](https://etherscan.io/tx/0xdf27e5a3538daa24321a2744e3bffbb067a4fe65f0d70008a781b544b1dcdcc9) succeeded at block 26,376,013.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xfd0fb6af reads ownerOf(tokenId) on the Uniswap V3 position manager (slot 6), requires the caller to be the agent stored for that owner and token (mapping slot 0x0d) and registered (slot 0x0c), checks a deadline and a per-caller nonce (slot 0x10), builds an EIP-712 digest and jumps to the signature routine at 0x4909 (its only caller). That routine reads the threshold (slot 0x11), recovers each (v,r,s) with OpenZeppelin tryRecover (STATICCALL to precompile 1 with all gas), requires strictly ascending signers, counts those present in the signer set index (mapping slot 0x0f) and returns when the count reaches the threshold; otherwise it reverts. updateSigners(address[],bool) (0x036ded0f) calls the onlyOwner check at 0x418a (owner in slot 2, OwnableUnauthorizedAccount) and adds (0x4f68) or removes (0x4a68) each address in the EnumerableSet at slots 0x0e/0x0f. setThreshold is owner-only too. At block 26,438,999 the set is [0x5fc3e4a0...c7b4], an account with no code; the threshold is 1; the owner 0x81195bf0...9f73 is an account with no code and 18 transactions; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code; the only signer test is the set lookup after ecrecover.
- Ruled out: A fixed gas amount: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL), so the change does not break it by itself; the replay of 0xdf27e5a3 under EIP-8151 alone succeeded.
- Ruled out: A dead owner: owner() is an account with no code and nonce 18, so it can call updateSigners.
- Ruled out: Replays: 0xdf27e5a3 reverts with code at the signer and succeeds with an EIP-7702 delegation; not cited, because the transaction also calls an external router whose own checks were not read.
- Ruled out: Other copies: the row names one more address with this code; this card covers only 0x60b4c271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
