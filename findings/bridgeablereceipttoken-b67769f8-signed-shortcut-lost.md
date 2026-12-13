---
id: bridgeablereceipttoken-b67769f8-signed-shortcut-lost
format: 2
title: preGRID holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for a holder that moves its account to real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb67769f8d77b9b302f897c6dc521ed5cce764bd4'
  name: BridgeableReceiptToken
  label: 'deployed by Upshift Finance: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69#code
  proxy_of: '0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69'
  copies: 58
  family: bca2bab536c16007a03840c8b182e7ef
  upgradeable: 'yes'
  admin: '0x94d2e028f5a9a5e0bbd57045c5d3315ad49a7e14'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; permit accepts only ECDSA.
evidence_level: source
checks:
- id: permit
  source: '0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69'
  file: BridgeableReceiptToken.sol
  line: 4111
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: match
  source: '0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69'
  file: BridgeableReceiptToken.sol
  lines:
  - 4138
  - 4145
  has: if (signer != holderAddr) revert InvalidSigner();
  says: permit reverts unless the recovered signer equals the holder, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69'
  file: BridgeableReceiptToken.sol
  line: 4246
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69'
  file: BridgeableReceiptToken.sol
  lines:
  - 4457
  - 4462
  has: return super.approve(spender, amount);
  says: approve is a direct call open to the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-base
  source: '0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69'
  file: BridgeableReceiptToken.sol
  lines:
  - 1878
  - 1882
  has: _approve(owner, spender, value);
  says: approve sets the allowance of msg.sender with no signature
  for:
  - evidence-2
  - justification
  - what
- id: name
  call: '0xb67769f8d77b9b302f897c6dc521ed5cce764bd4'
  fn: symbol()(string)
  is: preGRID
  says: the proxy is initialized as preGRID
  for:
  - what
- id: supply
  call: '0xb67769f8d77b9b302f897c6dc521ed5cce764bd4'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: fullname
  call: '0xb67769f8d77b9b302f897c6dc521ed5cce764bd4'
  fn: name()(string)
  is: K3 DayFi Pre-Deposit Vault
  says: the proxy is initialized as K3 DayFi Pre-Deposit Vault
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b67769f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeableReceiptToken proxy, K3 DayFi Pre-Deposit Vault (preGRID, verified): permit accepts
    only the holder''s ECDSA signature, with no ERC-1271 path; approve stays direct (a holder''s lock blocks approve
    and transferFrom alike). Re-rated from LOW to INFORMATIONAL PQ-19. Supply is 0 at the block and nothing called
    it in 90 days. Refuter agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BridgeableReceiptToken.sol:4111-4145) accepts only an ecrecover signer equal to the holder, no ERC-1271; approve (4457-4462, 1878-1882) stays a direct call; name, symbol, supply 0 match the node"
  claims: "61b5ffb07bda469c39c36795bcf60ece80f3bed5290ae609d2fa279008568d2d"
related: []
---

## What happens

This token, K3 DayFi Pre-Deposit Vault (preGRID), lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and approve by direct call stays open. No tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69#code) recovers the signer with ecrecover and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0x3369f68360a1a00e5f1b7b937f7ecbb02bfd5e69#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to BridgeableReceiptToken (a LayerZero OFT ERC-20). permit (lines 4111-4146) builds the EIP-712 digest with the holder's nonce, calls _recover (lines 4231-4250), which rejects high s and calls ecrecover, and reverts InvalidSigner unless the recovered address equals holderAddr; it then calls _approve. There is no ERC-1271 path. approve (lines 4457-4462) calls ERC20Upgradeable.approve (lines 1878-1882), which sets the allowance of msg.sender without a signature, so a holder with real code keeps the same act by a direct call. At the block the proxy is initialized (name and symbol set, owner 0x6675...d41a) and totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 58 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: the source has no isValidSignature call.
- Ruled out: a break with nobody migrating: the family's replayed transaction passes under EIP-8151 alone and with a 7702 delegation, and fails only with real code at the signer; it is not cited because it is another address of the family.
- Ruled out: approve is blocked while the owner has locked a holder's tokens (ifTokensNotLocked), but permit is not; transferFrom is then blocked for that holder too, so the allowance is of no use until the lock ends.
- Ruled out: an unused implementation: this address is the proxy, initialized with its own name, symbol and owner at the block.
- Ruled out: 57 other addresses run the same implementation code; their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
