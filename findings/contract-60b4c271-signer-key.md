---
id: contract-60b4c271-signer-key
format: 2
title: "Uniswap position gateway runs agent orders on one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged signer key plus an agent's key acts on users' positions; the owner can only swap the signer."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x60b4c271eed9f03f2a37796ca97387f87e97ce89#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x81195bf094dfc181c1b2edd603249f40dbbf9f73"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum signature, and have users move their approval."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  has: "60015afa"
  says: "the code calls the ecrecover precompile (address 1) forwarding all gas"
  for:
  - evidence-1
  - what
- id: "inset"
  bytecode: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  has: "5f52600f60205260405f2054614a10575b600190920191614958"
  says: "a recovered address counts only if it is in the signer set index (mapping slot 0x0f)"
  for:
  - evidence-1
  - what
- id: "thresh"
  bytecode: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  has: "5b601154908115612827575f9060425f91614921615569565b"
  says: "the signature routine reads the threshold from slot 0x11 and builds the EIP-712 digest"
  for:
  - evidence-1
- id: "upd"
  bytecode: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  has: "5b346101df576138ff36613c48565b9161390861418a565b"
  says: "updateSigners starts with the owner check at 0x418a"
  for:
  - evidence-2
  - justification
  - action
- id: "signers"
  call: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  fn: "getSigners()(address[])"
  is: ["0x5fc3e4a0323493cfd696177eca090cbff122c7b4"]
  says: "the signer set holds one key"
  for:
  - evidence-2
  - what
- id: "thr1"
  call: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  fn: "threshold()(uint256)"
  is: 1
  says: "one signature is enough"
  for:
  - evidence-2
- id: "owner"
  call: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  fn: "owner()(address)"
  is: "0x81195bf094dfc181c1b2edd603249f40dbbf9f73"
  says: "the owner who can call updateSigners"
  for:
  - evidence-2
  - justification
  - action
- id: "txok"
  tx: "0xdf27e5a3538daa24321a2744e3bffbb067a4fe65f0d70008a781b544b1dcdcc9"
  to: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  ok: true
  says: "a signed operation (selector 0xfd0fb6af) succeeded"
  for:
  - evidence-3
- id: "agent"
  bytecode: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  has: "5260405f206004355f5260205273ffffffffffffffffffffffffffffffffffffffff60405f205416803314908115916117e657"
  says: "the signed operation requires the caller to be the agent stored for the position's owner and token"
  for:
  - what
- id: "npm"
  call: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  fn: "nonfungiblePositionManager()(address)"
  is: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  says: "the positions are Uniswap V3 position NFTs"
  for:
  - what
- id: "onlyowner"
  bytecode: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  has: "5b73ffffffffffffffffffffffffffffffffffffffff6002541633036141ab57565b7f118cdaa7"
  says: "the check at 0x418a reverts unless the caller is the owner stored in slot 2"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x60b4c271eed9f03f2a37796ca97387f87e97ce89"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused"
  for:
  - what
  - notes
- id: "owner-live"
  nonce: "0x81195bf094dfc181c1b2edd603249f40dbbf9f73"
  min: 18
  says: "the owner key has sent 18 transactions"
  for:
  - justification
  - notes
- id: "signer-key"
  nonce: "0x5fc3e4a0323493cfd696177eca090cbff122c7b4"
  is: 0
  says: "the signer is a key that has sent no transaction"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Agent operations on users' Uniswap positions need one stored signer's ECDSA signature, unpaused; the code is fixed and the owner only swaps the signer, so the fix is a new deployment users move to: MEDIUM fits."
  claims: "ba1de39dcd8401164f76df22e8e76dbbd13d7e22b03db41addd4da3ade76e068"
related:
- autocoinpoolgateway-60b4c271-rotate-signer-before-migrating
---

## What happens

This gateway lets a registered agent act on a user's Uniswap V3 position when one stored key has also signed the operation with ECDSA. A quantum attacker who derives both keys can act on the positions of users who approved the gateway.

## Evidence

- The [contract code](https://etherscan.io/address/0x60b4c271eed9f03f2a37796ca97387f87e97ce89#code) recovers each signature with ecrecover and counts it only if the address is in the stored signer set.
- The [signer set](https://etherscan.io/address/0x60b4c271eed9f03f2a37796ca97387f87e97ce89#readContract) holds one key, the threshold is 1, and updateSigners is owner-only.
- A [signed operation](https://etherscan.io/tx/0xdf27e5a3538daa24321a2744e3bffbb067a4fe65f0d70008a781b544b1dcdcc9) succeeded at block 26,376,013.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xfd0fb6af reads ownerOf(tokenId) on the Uniswap V3 position manager (slot 6), requires the caller to be the agent stored for that owner and token (mapping slot 0x0d) and registered (slot 0x0c), checks a deadline and a per-caller nonce (slot 0x10), builds an EIP-712 digest and jumps to the signature routine at 0x4909 (its only caller). That routine reads the threshold (slot 0x11), recovers each (v,r,s) with OpenZeppelin tryRecover (STATICCALL to precompile 1 with all gas), requires strictly ascending signers, counts those present in the signer set index (mapping slot 0x0f) and returns when the count reaches the threshold; otherwise it reverts. updateSigners(address[],bool) (0x036ded0f) calls the onlyOwner check at 0x418a (owner in slot 2, OwnableUnauthorizedAccount) and adds (0x4f68) or removes (0x4a68) each address in the EnumerableSet at slots 0x0e/0x0f. setThreshold is owner-only too. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 22,534 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x81195bf094dfc181c1b2edd603249f40dbbf9f73
- Sourcify and Etherscan for 0x60b4c271eed9f03f2a37796ca97387f87e97ce89: not verified
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the gateway is not paused; the owner is a key with 18 transactions and the one signer a key that has sent none.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the pause, owner and signer checks.
