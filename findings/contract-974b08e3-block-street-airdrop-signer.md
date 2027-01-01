---
id: contract-974b08e3-block-street-airdrop-signer
format: 2
title: Block Street airdrop trusts one ECDSA signer a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: One ECDSA key authorises all claims; the owner can only swap it or end the airdrop, so a fix is a
  redeploy.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  code: decompiled
  code_url: code/0x4e04835ecbaee22ff9bbfc55691053ca3917d7c90755303053817a0ac506497e.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x39830bb4a204278e7d2efd6ae6da50454add9999'
value:
  usd: 16
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: funds-loss
action: End the airdrop and withdraw the remaining BSB, then redeploy claims as a Merkle distribution or with a
  post-quantum signer.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  has: 600160a01b0316602082602481845afa
  says: the runtime code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: claim
  selector: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: claim(uint256,uint256,bytes)
  says: the claim function taking amount, deadline and signature is in the code
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: signer()(address)
  is: '0x7777ca93a25733502999ffff9eeb9ca139e35629'
  says: the stored signer key
  for:
  - evidence-2
  - what
- id: signereoa
  code: '0x7777ca93a25733502999ffff9eeb9ca139e35629'
  is: empty
  says: the signer is a plain key account
  for:
  - what
- id: setsigner
  selector: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: setSigner(address)
  says: the owner can swap the signer address
  for:
  - evidence-2
  - justification
- id: end
  selector: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: endAirdrop()
  says: the owner can end the airdrop
  for:
  - action
  - evidence-3
  - justification
- id: withdraw
  selector: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: withdrawRemaining(address)
  says: the owner can withdraw the remaining tokens
  for:
  - action
  - evidence-3
  - whose
- id: ended
  call: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: isEnded()(bool)
  is: 'false'
  says: claims are open at the block
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  fn: owner()(address)
  is: '0x39830bb4a204278e7d2efd6ae6da50454add9999'
  says: the owner
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x39830bb4a204278e7d2efd6ae6da50454add9999'
  min: 30
  says: the owner is a key account that has sent transactions
  for:
  - action
  - evidence-2
- id: bal
  call: '0xdb6ba5d510f114f9b2ea08bea7d30e32eee33411'
  fn: balanceOf(address)(uint256)
  args:
  - '0x974b08e3ca65406451cb5867c032eb276fcf90b4'
  is: '225488835128098385141504'
  says: the contract holds 225,488 BSB
  for:
  - justification
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: with a test key stored as signer, one signed claim takes all 225,488 BSB and another key's is refused; claims are open and only the owner can end them."
  claims: "0189829ac09ccbc353aaa6b41bc598b98811307eb27e3eeae016d7835400dda7"
related: []
---

## What happens

The contract pays BSB to callers of claim who present an amount signed by its one signer key; it holds 225,488 BSB and claims are open. A quantum attacker who recovers that key from a published claim signature can sign large claims to fresh addresses and take the remaining BSB.

## Evidence

- [claim](https://etherscan.io/address/0x974b08e3ca65406451cb5867c032eb276fcf90b4#code) takes an amount, deadline and signature and calls the ecrecover precompile.
- [signer and setSigner](https://etherscan.io/address/0x974b08e3ca65406451cb5867c032eb276fcf90b4#code) hold and swap one ECDSA signer address; the owner is a live account.
- [endAirdrop and withdrawRemaining](https://etherscan.io/address/0x974b08e3ca65406451cb5867c032eb276fcf90b4#code) let the owner stop claims and move the BSB out; the airdrop is not ended.

## Reviewer notes

### Mechanism

From bytecode (unverified): claim(uint256 amount, uint256 deadline, bytes signature) (0x5eddd157) takes a reentrancy guard, reverts if the ended flag in slot 1 is set or hasClaimed[msg.sender], requires block.timestamp <= deadline <= block.timestamp+300 and amount > 0, hashes msg.sender, amount, deadline, chainid and this address under the Ethereum Signed Message prefix, STATICCALLs precompile 0x01 and requires the result to equal signer() (slot 1), then transfers amount of BSB (0xdb6ba5d5...) to the caller. No per-user allocation is stored, so one forged signature can take the whole balance. setSigner (0x6c19e783, onlyOwner) replaces the signer with another address; endAirdrop (0x726b5bad) sets the ended flag; withdrawRemaining (0xfd0cdcdb) sends the whole BSB balance to an address the owner names. No upgrade path: not a proxy, no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or other non-ECDSA path for the signer: the only check is the ecrecover result compared with signer().
- Ruled out: An upgrade in place: the contract is not a proxy.
- Ruled out: Rotating the signer with setSigner: the new key is ECDSA too, so the exposure stays.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
