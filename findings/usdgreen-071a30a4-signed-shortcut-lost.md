---
id: usdgreen-071a30a4-signed-shortcut-lost
format: 2
title: The USDG token's permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x071a30a446c4f640c007db04bda86e618327af64'
  name: USDGreen
  code: verified
  code_url: https://etherscan.io/address/0x02fd4060b3bf31714c716f5620448cef8502f349#code
  proxy_of: '0x02fd4060b3bf31714c716f5620448cef8502f349'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc69a7c4c5a0e34e4626b4c5c589d4fcbf9ee12d7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to use approve instead of permit; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x02fd4060b3bf31714c716f5620448cef8502f349'
  file: USDGreen.sol
  line: 1603
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x02fd4060b3bf31714c716f5620448cef8502f349'
  file: USDGreen.sol
  lines:
  - 1604
  - 1606
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder, then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x02fd4060b3bf31714c716f5620448cef8502f349'
  file: USDGreen.sol
  lines:
  - 1213
  - 1216
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x02fd4060b3bf31714c716f5620448cef8502f349'
  file: USDGreen.sol
  lines:
  - 1660
  - 1661
  has: function mint(address to, uint amount) external onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: supply
  call: '0x071a30a446c4f640c007db04bda86e618327af64'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: owner
  call: '0x071a30a446c4f640c007db04bda86e618327af64'
  fn: owner()(address)
  args: []
  is: '0x20af3333e00b10fe97ead204ba86a1c19a23a575'
  says: the proxy is initialized and has an owner
  for:
  - what
- id: owner-eoa
  code: '0x20af3333e00b10fe97ead204ba86a1c19a23a575'
  is: empty
  says: the owner is a plain account with no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-071a30a4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDGreen proxy (USDG): permit accepts only an ECDSA signature recovering to the holder, beside a
    direct approve: PQ-19, INFORMATIONAL. Zero supply at the block; the owner, an account without code, can mint
    and also owns the proxy''s admin. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recover == owner with no ERC-1271 branch (USDGreen.sol:1603-1606) beside a direct approve (1213-1216); supply, owner and ProxyAdmin owner read on the node"
  claims: "8f4bd46eceb321942ead7730ca547e277bbeb97425594160573589bb844b7bf7"
related: []
---

## What happens

USD Green lets a holder grant an allowance by an ECDSA permit signature, which must recover to the holder. A holder whose account takes real code loses permit; approve by a direct call still works. At the block the token has no supply; its owner, a plain account, can mint.

## Evidence

- [permit](https://etherscan.io/address/0x02fd4060b3bf31714c716f5620448cef8502f349#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x02fd4060b3bf31714c716f5620448cef8502f349#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to the USD Green logic. permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (Solidity ecrecover, all gas forwarded) and requires signer == owner, then sets the allowance. There is no ERC-1271 branch. approve(spender, amount) sets the caller's own allowance directly. At block 26,438,999 totalSupply() is 0 and owner() is 0x20af3333e00b10fe97ead204ba86a1c19a23a575, an account with no code, which can mint with mint(to, amount). The same account owns the ProxyAdmin that can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit compares the recovered address with the holder and has none.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: an unused address: the proxy is initialized at the block (owner() returns a live account), so this card is about the proxy itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
