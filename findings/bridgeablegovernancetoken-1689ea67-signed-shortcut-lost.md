---
id: bridgeablegovernancetoken-1689ea67-signed-shortcut-lost
format: 2
title: SHIFT token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder that takes real code loses permit but still approves by a direct call, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1689ea671958f66b3d97244e6cfc6ff65fb53f7c'
  name: BridgeableGovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0x08beae6a9063385ea7531cc6fb33fc58a4852e25#code
  proxy_of: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc83cc35f734ace89402974a7979528aef8a1ab9b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve by a direct call; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  line: 4138
  has: address signer = _recover(h, v, r, s);
  says: permit recovers the signer of the EIP-712 permit digest
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  line: 4139
  has: if (signer != holderAddr) revert InvalidSigner();
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  line: 4145
  has: _approve(holderAddr, spenderAddr, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  line: 4246
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is plain ecrecover with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  lines:
  - 4454
  - 4458
  has: return super.approve(spender, amount);
  says: approve is a direct call that sets the caller's allowance, unless the owner locked the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-erc20
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  lines:
  - 1878
  - 1881
  has: _approve(owner, spender, value);
  says: the ERC-20 approve sets the allowance of msg.sender without a signature
  for:
  - evidence-2
  - justification
  - what
- id: name
  call: '0x1689ea671958f66b3d97244e6cfc6ff65fb53f7c'
  fn: name()(string)
  args: []
  is: SHIFT
  says: the proxy's token is named SHIFT
  for:
  - what
- id: supply
  call: '0x1689ea671958f66b3d97244e6cfc6ff65fb53f7c'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: domain
  call: '0x1689ea671958f66b3d97244e6cfc6ff65fb53f7c'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x1d3c91331f0c35cde93db14f2dc1592632f8a7d53853e2e518b55d850f8e3aba'
  says: 'the proxy was initialized: its permit domain separator is set'
  for:
  - notes
- id: owner
  call: '0x1689ea671958f66b3d97244e6cfc6ff65fb53f7c'
  fn: owner()(address)
  args: []
  is: '0xc573100a879f480c9ae5290f865a1e354f4ba67f'
  says: the proxy has an owner set at initialization
  for:
  - notes
- id: credit
  source: '0x08beae6a9063385ea7531cc6fb33fc58a4852e25'
  file: BridgeableGovernanceToken.sol
  line: 3790
  has: uint256 amountReceivedLD = _credit(toAddress, _toLD(_message.amountSD()), _origin.srcEid);
  says: tokens bridged in from another chain are credited here, so supply can appear later
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1689ea67, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeableGovernanceToken proxy (SHIFT): permit accepts only an ECDSA signature from the holder,
    with no ERC-1271 path, beside a direct approve: PQ-19, INFORMATIONAL. Set up but zero supply at the block; tokens
    can still arrive by bridge or minter, so dormant rather than closed. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == holderAddr with no ERC-1271 path (lines 4138-4139, 4246); approve sets the caller's allowance directly (4454-4458, 1878-1881); supply 0 read, path dormant"
  claims: "e779cb6d7189ecf1b11570db133f0cdeb1cc393b2474606f6e49d8284743987a"
related: []
---

## What happens

The SHIFT token lets a holder approve a spender by an ECDSA permit signature or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block its supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x08beae6a9063385ea7531cc6fb33fc58a4852e25#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x08beae6a9063385ea7531cc6fb33fc58a4852e25#code) sets the same allowance for the caller and takes no signature.

## Reviewer notes

### Mechanism

The proxy runs BridgeableGovernanceToken, a LayerZero OFT ERC-20. permit (lines 4111-4146) builds the EIP-712 digest with the stored domain separator and the holder's nonce, calls _recover (ecrecover at line 4246, which rejects a high s and a zero result), requires the result to equal holderAddr (line 4139), increments the nonce and calls _approve(holderAddr, spender, value). Under EIP-8151 ecrecover returns nothing for a holder with real code, so _recover reverts with InvalidSignature. approve (lines 4454-4458, then ERC20Upgradeable lines 1878-1881) sets the same allowance for msg.sender without a signature. The proxy is initialized at the block: the domain separator is set, owner() is set and name() is SHIFT. totalSupply() is 0, so nobody holds tokens today; tokens can arrive by a bridge credit (OFT _lzReceive, line 3790) or a minter, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call; permit compares the ecrecover result only.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas, so nothing fails with nobody migrating.
- Ruled out: an unused address: this proxy is initialized (domain separator, owner and name set at the block); the implementation 0x08beae6a calls _disableInitializers in its constructor and is not this row.
- Ruled out: an exception to the direct path: approve carries ifTokensNotLocked(msg.sender), so a holder the owner has locked with lockTokens cannot approve directly while permit has no such check; with zero supply no holder is affected at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
