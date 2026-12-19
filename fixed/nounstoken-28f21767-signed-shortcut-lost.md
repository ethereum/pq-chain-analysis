---
id: nounstoken-28f21767-signed-shortcut-lost
format: 2
title: nuNOUN holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  name: NounsToken
  code: verified
  code_url: https://etherscan.io/address/0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51#code
  copies: 5
  family: af807ed4a4b579b9e41135f856118d0a
  upgradeable: 'no'
  admin: '0x409f12bd6b974ed7e639de6c411bac04525725b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: bysig-fn
  selector: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: delegate-fn
  selector: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-1
  - what
- id: bysig-recover
  source: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  file: contracts/base/ERC721Checkpointable.sol
  line: 139
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-require
  source: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  file: contracts/base/ERC721Checkpointable.sol
  line: 140
  has: 'require(signatory != address(0), ''ERC721Checkpointable::delegateBySig: invalid signature'');'
  says: the recovered address must be non-zero or the call reverts
  for:
  - action
  - justification
  - what
- id: bysig-acts
  source: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  file: contracts/base/ERC721Checkpointable.sol
  line: 143
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: direct
  source: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 112
  - 115
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets a holder delegate by its own call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  fn: symbol()(string)
  is: nuNOUN
  says: the token's symbol is nuNOUN
  for:
  - what
- id: minter-open
  call: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  fn: isMinterLocked()(bool)
  is: false
  says: the minter is not locked, so the owner can still replace it
  for:
  - evidence-2
  - what
- id: setminter
  source: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  file: contracts/NounsToken.sol
  line: 227
  has: function setMinter(address _minter) external override onlyOwner whenMinterNotLocked {
  says: the owner sets the minter while it is not locked
  for:
  - what
- id: owner
  call: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  fn: owner()(address)
  is: '0x409f12bd6b974ed7e639de6c411bac04525725b2'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x409f12bd6b974ed7e639de6c411bac04525725b2'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x409f12bd6b974ed7e639de6c411bac04525725b2'
  is: 90
  says: the owner has sent 90 transactions
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-28f21767, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NounsToken (nuNouns/nuNOUN) at 0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51: standalone ERC-721
    checkpoint token. delegateBySig recovers the signer with ecrecover (ERC721Checkpointable.sol line 139), requires
    it non-zero (line 140) and delegates that signer''s votes (line 143); delegate(address) delegates msg.sender
    directly (lines 112-115). No ERC-1271 selector exists. A holder whose account takes real code loses delegateBySig,
    while an EIP-7702 delegation keeps working and direct delegate still works. LOW -> INFORMATIONAL PQ-19, liveness.
    totalSupply is 0, isMinterLocked is false, owner 0x409f12bd6b974ed7e639de6c411bac04525725b2 has no code and
    nonce 90; the contract holds 0 ETH and 0 priced tokens and is not a proxy. Open question: whose value is at
    stake is not shown (zero supply, no ETH; unpriced token holdings were not read), so the card stays a candidate.
    The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ecrecover and delegates the signer's votes, direct delegate uses msg.sender, no ERC-1271 selector exists, and supply/minter/owner facts match the node. The open question keeps the card a candidate."
  claims: "15e1c9f416f9c220a788bca15305c68bde19993a6d1288fb1cccf35c8bc40a43"
related: []
---

## What happens

The nuNOUN token lets a holder delegate its votes with an ECDSA signature or a direct delegate call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The path is dormant: no token exists at the block, and the owner can still set a new minter.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51#code) recovers the signer with ecrecover and delegates its votes; [delegate](https://etherscan.io/address/0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51#code) does the same for the caller.
- [The token](https://etherscan.io/address/0x28f21767b2dbc50cacce730c5ccaff6f25ddfd51) has no supply at the block and its minter is not locked; the owner is a live account.

## Reviewer notes

### Mechanism

delegateBySig (contracts/base/ERC721Checkpointable.sol, lines 126-144) builds an EIP-712 digest, recovers the signatory with ecrecover at line 139, requires it non-zero at line 140, consumes its nonce and checks the signed expiry, then calls _delegate(signatory, delegatee) at line 143. There is no ERC-1271 branch: neither isValidSignature selector is in the runtime code. delegate (lines 112-115) calls _delegate(msg.sender, delegatee) with no signature, so the same holder can still delegate by sending the call itself. Under EIP-8151 the recovery returns no address for an account with real code, so delegateBySig reverts at line 140; a 7702-delegated account still recovers. At the block totalSupply() is 0, so no votes exist to delegate now. mint (NounsToken.sol line 163) is onlyMinter; setMinter (line 227) is onlyOwner and whenMinterNotLocked; isMinterLocked() is false and owner() is 0x409f12bd6b974ed7e639de6c411bac04525725b2, an account with no code and nonce 90, so the owner can install a working minter.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch (lines 126-144).
- Ruled out: a fixed gas amount for the recovery: ecrecover is called as a Solidity builtin at line 139, not through an assembly call with a capped gas amount.
- Ruled out: a closed path: totalSupply() is 0 at the block, but isMinterLocked() is false, setMinter is onlyOwner and the owner is an account without code with 90 transactions, so the owner can still set a new minter; the path is dormant rather than closed for good.
- Ruled out: another signed function left out of this card: no other function in the verified source calls ecrecover; the ERC721 approve has no permit path.
- Ruled out: a proxy implementation: the EIP-1967 implementation slot is empty, and the scan's runs table records no proxy, clone or 7702 account running this code (proxies_here 0, run_by_proxy 0, run_by_delegate 0, run_by_7702 0). The 4 other addresses that run this code are their own rows and their state was not read.
- Ruled out: funds at stake at the block: the contract holds no ETH and totalSupply() is 0; token holdings other than priced tokens were not read.

### Questions

- Whose value is at stake is not shown: the contract holds no ETH and no token exists at the block (totalSupply 0); token holdings other than priced tokens were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
