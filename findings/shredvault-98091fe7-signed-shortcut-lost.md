---
id: shredvault-98091fe7-signed-shortcut-lost
format: 2
title: Shred vault share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals break, for a holder who moves to real code; direct approve and deposit still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98091fe7a6c360693d78da2c63c6e6170f0678c6'
  name: ShredVault
  code: verified
  code_url: https://etherscan.io/address/0x785447535fbdcbacfbda31a2417462820e015b44#code
  proxy_of: '0x785447535fbdcbacfbda31a2417462820e015b44'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to use approve and deposit instead of permits.
evidence_level: source
checks:
- id: impl
  storage: '0x98091fe7a6c360693d78da2c63c6e6170f0678c6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000785447535fbdcbacfbda31a2417462820e015b44'
  says: the proxy runs the ShredVault implementation
  for:
  - what
- id: name
  call: '0x98091fe7a6c360693d78da2c63c6e6170f0678c6'
  fn: name()(string)
  is: Shred USD
  says: the proxy is initialized as Shred USD
  for:
  - what
- id: supply
  call: '0x98091fe7a6c360693d78da2c63c6e6170f0678c6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shUSD exists at the block
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98091fe7a6c360693d78da2c63c6e6170f0678c6'
  is: '0'
  says: the vault holds no USDC at the block
  for:
  - what
- id: permit-recover
  source: '0x785447535fbdcbacfbda31a2417462820e015b44'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x785447535fbdcbacfbda31a2417462820e015b44'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 66
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
- id: approve
  source: '0x785447535fbdcbacfbda31a2417462820e015b44'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: a holder can approve directly without a signature
  for:
  - action
  - justification
  - what
- id: deposit
  source: '0x785447535fbdcbacfbda31a2417462820e015b44'
  file: src/core/ShredVault.sol
  line: 298
  has: function deposit(uint256 assets, address receiver) public whenNotPaused nonReentrant
  says: deposit takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x785447535fbdcbacfbda31a2417462820e015b44'
  file: src/core/ShredVault.sol
  lines:
  - 278
  - 279
  has: $.usdc.safeTransferFrom(msg.sender, address(this), assets);
  says: a deposit pulls the depositor's USDC and mints shUSD to the receiver
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-98091fe7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-19): the Shred USD proxy (verified source, added in review) accepts shUSD permits
    only on an ECDSA signature from the owner, with no ERC-1271 path; approve and deposit work directly. No shUSD
    exists at the block. depositWithPermit''s USDC permit belongs to USDC''s own row. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signature check accepts only ECDSA signatures from the expected key or keys with no ERC-1271 path, and the stated alternative (direct approve, or replacing the keys) works. A migration notice at INFORMATIONAL."
  claims: "3509452de6143e4ac1c8c33ecc4b7ac6ea0bb7794703936be0b410565f2e2585"
related: []
---

## What happens

The Shred USD vault mints shUSD for USDC and lets a holder approve shUSD by an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. Direct approve and deposit stay open. At the block no shUSD exists and the vault holds no USDC.

## Evidence

- [permit](https://etherscan.io/address/0x785447535fbdcbacfbda31a2417462820e015b44#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [deposit](https://etherscan.io/address/0x785447535fbdcbacfbda31a2417462820e015b44#code) takes USDC from the caller's allowance and needs no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to ShredVault (implementation slot). ERC20PermitUpgradeable.permit (lines 47-70) builds the EIP-712 hash, calls ECDSA.recover and reverts unless the recovered address equals owner, then approves. Under EIP-8151 recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. ShredVault.depositWithPermit (lines 325-363) wraps USDC's permit in try/catch and then only requires the caller's USDC allowance, so a prior approve keeps it working. deposit (lines 298-313) pulls USDC from msg.sender with safeTransferFrom and mints shares to the receiver. ERC20 approve and transfer need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in the shUSD permit: permit calls ECDSA.recover only (ERC20PermitUpgradeable lines 64-67).
- Ruled out: a break with nobody migrating: no fixed gas is passed to the precompile; OpenZeppelin ECDSA uses the ecrecover opcode path with all gas.
- Ruled out: depositWithPermit locking anyone: a failed USDC permit is caught (line 334) and the deposit proceeds on an existing allowance; how USDC itself treats permits from owners with real code is USDC's own row.
- Ruled out: an unused address: the proxy is initialized (name 'Shred USD', USDC set in the vault storage) and not paused, though no shUSD is issued at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
