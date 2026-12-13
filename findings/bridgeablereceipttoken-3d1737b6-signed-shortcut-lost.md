---
id: bridgeablereceipttoken-3d1737b6-signed-shortcut-lost
format: 2
title: svUSDC holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d1737b68f4dd1b1aafe090a2a763fbfcf4bd80e'
  name: BridgeableReceiptToken
  code: verified
  code_url: https://etherscan.io/address/0x6b1f6e41d5b643fb54646887e62e636a9c159e40#code
  proxy_of: '0x6b1f6e41d5b643fb54646887e62e636a9c159e40'
  copies: 9
  family: b030c7b10820a9473b30fbf4c6f0c78e
  upgradeable: 'yes'
  admin: '0x7eb5d4dfea2d72d32c65ea6934a0607ec9308cf7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their account takes real code.
evidence_level: source
checks:
- id: permit-match
  source: '0x6b1f6e41d5b643fb54646887e62e636a9c159e40'
  file: BridgeableReceiptToken.sol
  lines:
  - 4138
  - 4139
  has: if (signer != holderAddr) revert InvalidSigner();
  says: permit requires the recovered signer to be the holder
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x6b1f6e41d5b643fb54646887e62e636a9c159e40'
  file: BridgeableReceiptToken.sol
  lines:
  - 4246
  - 4247
  has: if (signer == address(0)) revert InvalidSignature();
  says: the signer comes from ecrecover and a zero result reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x6b1f6e41d5b643fb54646887e62e636a9c159e40'
  file: BridgeableReceiptToken.sol
  line: 4145
  has: _approve(holderAddr, spenderAddr, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
  - whose
- id: approve
  source: '0x6b1f6e41d5b643fb54646887e62e636a9c159e40'
  file: BridgeableReceiptToken.sol
  lines:
  - 4457
  - 4462
  has: return super.approve(spender, amount);
  says: approve is a direct call by the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-base
  source: '0x6b1f6e41d5b643fb54646887e62e636a9c159e40'
  file: BridgeableReceiptToken.sol
  lines:
  - 1878
  - 1881
  has: _approve(owner, spender, value);
  says: the base approve sets the caller's allowance
  for:
  - evidence-2
- id: name
  call: '0x3d1737b68f4dd1b1aafe090a2a763fbfcf4bd80e'
  fn: name()(string)
  is: SingularV USD
  says: the token at this address is SingularV USD
  for:
  - what
- id: supply
  call: '0x3d1737b68f4dd1b1aafe090a2a763fbfcf4bd80e'
  fn: totalSupply()(uint256)
  is: '294551699'
  says: holders hold 294.55 svUSDC (6 decimals) at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d1737b6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SingularV USD (svUSDC) bridgeable receipt token: permit checks ECDSA only with no ERC-1271 or code-size
    fallback, so a holder whose account takes real code loses permit but can still approve directly; permit skipping
    the holder lock allows nothing approve does not, since transferFrom checks the same lock. INFORMATIONAL PQ-19,
    project left empty. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer via ecrecover and requires it to equal holderAddr (lines 4138-4139, 4246-4247); approve (4457-4462) gives holders the direct path; name and symbol svUSDC read on node"
  claims: "9addf8959b81b31fdec664c7dc07117b408210bb7efcb78dc911b75a533cdaac"
related: []
---

## What happens

This token (SingularV USD, svUSDC) lets a holder approve a spender with an ECDSA-signed permit. Once the holder's account takes real code, the signature no longer recovers and permit reverts; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x6b1f6e41d5b643fb54646887e62e636a9c159e40#code) recovers the signer with ecrecover, reverts on a zero result, and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x6b1f6e41d5b643fb54646887e62e636a9c159e40#code) sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs BridgeableReceiptToken. permit (BaseLayerZeroErc20, lines 4111-4146) builds the EIP-712 digest with the holder's nonce, calls _recover (lines 4231-4250), which calls ecrecover and reverts InvalidSignature on a zero address, then requires the signer to equal holderAddr (line 4139) and approves (line 4145). Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder. approve (lines 4457-4462) lets the holder set the same allowance directly, unless the owner has locked its tokens (ifTokensNotLocked), in which case transferFrom is also blocked for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none; _recover uses ecrecover only (lines 4231-4250).
- Ruled out: unused implementation: the proxy is initialized at the block (name() returns SingularV USD, totalSupply() is 294,551,699 base units, owner() is set).
- Ruled out: a fixed gas amount or a real transaction failing under EIP-8151 alone: the recovery is a plain ecrecover forwarding all gas, and the dossier lists no replays or recoveries in the trace window.
- Ruled out: a lock difference: approve checks the owner's per-holder lock and permit does not; a locked holder cannot use the allowance anyway, since transferFrom checks the same lock (lines 4449-4455).
- Ruled out: the address holds nothing itself (value 0); the 8 other addresses running this code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
