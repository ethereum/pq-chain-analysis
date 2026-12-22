---
id: traderclaim-24057345-fixed-signer
format: 2
title: MON trader claims stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; traders who hold its claims cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  name: TraderClaim
  code: verified
  code_url: https://etherscan.io/address/0x2405734520be2341bf62ff4f94b181dd1b665d8e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a claim contract whose signer can be replaced before the signer key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  file: contracts/TraderClaim.sol
  lines:
  - 44
  - 47
  has: ecrecover(digest, v, r, s) == signer,
  says: claim requires the ECDSA-recovered address to equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  file: contracts/TraderClaim.sol
  line: 16
  has: address public immutable signer = address(0xBf1B0912F22bc74C23Da8bC3A297C7251536c1D5);
  says: the signer is an immutable fixed at deployment; no function sets it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  file: contracts/TraderClaim.sol
  lines:
  - 29
  - 42
  has: keccak256(abi.encode(CLAIM_HASH_TYPE, msg.sender, period, amount))
  says: claim is public and the signed message names the caller, so the trader sends the signer's signature
  for:
  - justification
  - what
- id: pay
  source: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  file: contracts/TraderClaim.sol
  line: 50
  has: monToken.transfer(msg.sender, amount);
  says: a valid claim sends MON to the caller
  for:
  - evidence-1
  - what
- id: emw
  source: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  file: contracts/TraderClaim.sol
  lines:
  - 54
  - 55
  has: function emergencyWithdraw(address wallet) public  onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role can send the whole MON balance to any wallet
  for:
  - evidence-2
- id: notadmin
  call: '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  is: false
  says: the signer key does not hold DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: signercode
  code: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: bal
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2405734520be2341bf62ff4f94b181dd1b665d8e'
  is: 31875000000000000000000
  says: the contract holds 31,875 MON (18 decimals)
  for:
  - what
- id: sym
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: symbol()(string)
  is: MON
  says: the token the contract pays is MON
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x24057345, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TraderClaim pays MON to a trader only when ecrecover returns a signer fixed in its code; no function
    replaces it. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness (the admin''s emergencyWithdraw still
    moves the MON), unfixed third-party: traders send the claims and cannot make the key vouch (owner''s rulings
    of 2026-12-19). The refuter agreed and read the admin holder from the deployment logs; the card stays a candidate
    on its open questions (admin, team). No corrections by the reader.'
- who: "reader-191"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TraderClaim.sol:16,45 require ecrecover == immutable signer with no setter, ERC-1271 path or other claim path; claimants submit it, so per PQ-17 ruling unfixed third-party holds"
  claims: "a93ed182f648bc0307b23c5c67654d65e2e429e7cc4a101916fcc79067279e77"
related: []
---

## What happens

TraderClaim pays MON to a trader who sends a claim signed with ECDSA by one signer key fixed in its code. If that key's account takes real code, every claim is refused, no function replaces the key, and traders cannot make it vouch. It holds 31,875 MON.

## Evidence

- [claim](https://etherscan.io/address/0x2405734520be2341bf62ff4f94b181dd1b665d8e#code) requires the recovered address to equal the immutable signer, then sends MON to the caller.
- [emergencyWithdraw](https://etherscan.io/address/0x2405734520be2341bf62ff4f94b181dd1b665d8e#code) lets the admin role move all MON out; the signer key does not hold that role.

## Reviewer notes

### Mechanism

claim(period, amount, v, r, s) is public. It builds an EIP-712 digest of (msg.sender, period, amount), requires ecrecover(digest, v, r, s) to equal the immutable signer 0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5, marks (msg.sender, period) as claimed and transfers amount of monToken (0xcacc19c5ca77e06d6578decac80408cc036e0499, symbol MON, 18 decimals) to msg.sender. The signer is an immutable set in the code; the contract is not a proxy and has no setter for it. The trader sends the transaction and submits the signer's signature, so under the amended EIP-8151 only the signer's own account could vouch, in the trader's transaction; the trader cannot make it do so. emergencyWithdraw (DEFAULT_ADMIN_ROLE) sends the whole MON balance to any wallet. At the block the signer is an account without code and nonce 0, and the contract holds 31,875 MON.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the signer key: claim needs the signer's signature whoever calls it, and the signer key does not hold DEFAULT_ADMIN_ROLE, so it cannot use emergencyWithdraw (hasRole false at the block).
- Ruled out: an ERC-1271 path: claim calls ecrecover directly and asks no signer code (line 45).
- Ruled out: fixed gas: Solidity's ecrecover forwards all available gas to the precompile; no constant gas amount is on the path.
- Ruled out: a rated re-checked signature (PQ-15): per the owner's rulings of 2026-12-19 a claim voucher that users submit, from a key fixed in the code, is this notice with unfixed third-party.
- Ruled out: a caller code-size gate (PQ-26): claim has no check of the caller's code and pays by an ERC-20 transfer.
- Ruled out: key already unusable: the signer address has no code at the block (an account without code, nonce 0, presumed live).

### Questions

- Who holds DEFAULT_ADMIN_ROLE at block 26,438,999 (RoleGranted logs from the contract's creation), and can that holder still call emergencyWithdraw to move the MON to a new claim contract?
- Which team runs this contract and holds the signer key? The verified source names neither.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
