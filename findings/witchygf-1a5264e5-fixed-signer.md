---
id: witchygf-1a5264e5-fixed-signer
format: 2
title: Witchy GF listed mints fail if a fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; both keys are constants and minters cannot make
  them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  name: WitchyGF
  code: verified
  code_url: https://etherscan.io/address/0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a84079639ecdb4d9653d2a8d70d1f11b4244a22'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: If a signer's account takes real code, serve the listed minters with the admin's vipMint, which needs no
  signature.
evidence_level: source
checks:
- id: keys
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 103
  - 104
  has: address constant FREE_SIGNER = 0x0A3B6998165Cc5551b766f0A6e1e305B5A98Cca6;
  says: the two signers are constants
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 167
  - 184
  has: _safeMint(msg.sender, count);
  says: the minter sends the call with the signature and receives the tokens
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  line: 195
  has: return keccak256(abi.encodePacked("WGFS", msg.sender));
  says: the signed message names the caller
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 211
  - 233
  has: '} else if (signer == PRESLAE_SIGNER) {'
  says: the recovered signer must be one of the two, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstate
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 160
  - 164
  has: saleState.preSaleActive = state.preSaleActive;
  says: an admin sets the three sale switches
  for:
  - what
- id: public
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 186
  - 192
  has: require(saleState.publicSaleActive, "Sale is not active");
  says: the public sale takes no signature
  for:
  - what
- id: price
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  line: 109
  has: uint256 public constant MINT_PRICE = 0.0678 ether;
  says: a public mint costs 0.0678 ETH
  for:
  - what
- id: cap
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 108
  - 136
  has: require(count + _totalMinted() < MAX_SUPPLY, "Mint count exceeds max supply");
  says: a mint must keep the total below the constant 7,890
  for:
  - evidence-2
  - what
- id: vip
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 149
  - 153
  has: function vipMint(address[] calldata to) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: an admin mints to any address without a signature
  for:
  - action
- id: withdraw
  source: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  file: contracts/WitchyGF.sol
  lines:
  - 253
  - 257
  has: payable(_msgSender()).transfer(balance);
  says: the sales' ETH goes to the admin that withdraws it
  for:
  - whose
- id: state
  storage: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  slot: 10
  is: '0x10001'
  says: free mints on, presale off, public sale on
  for:
  - what
- id: supply
  call: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  fn: totalSupply()(uint256)
  is: 4439
  says: 4,439 tokens exist
  for:
  - evidence-2
  - what
- id: name
  call: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  fn: name()(string)
  is: Witchy GF
  says: the collection is Witchy GF
  for:
  - what
- id: adminrole
  call: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4a84079639ecdb4d9653d2a8d70d1f11b4244a22'
  is: true
  says: the owner's account holds the admin role
  for:
  - action
  - what
- id: f1code
  code: '0x0a3b6998165cc5551b766f0a6e1e305b5a98cca6'
  is: empty
  says: the free-mint signer has no code
  for:
  - notes
- id: f2code
  code: '0xd1769411fc2ddb050a99011d9a41320c6013ec74'
  is: empty
  says: the presale signer has no code
  for:
  - notes
- id: used
  tx: '0xc735323248454cbd44be430652758ea732494654af6346f1b430234ff49b7b4d'
  to: '0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf'
  ok: true
  says: a listed mint of October 2022 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a5264e5, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Witchy GF: free and presale mints need a signature of one of two constant keys, and minters
    submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Free mints are open,
    the presale is off. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Witchy GF: free and presale mints need a signature of one of two constant keys, and minters submit it. PQ-17 INFORMATIONAL, liveness, unfixed thi"
  claims: "daf1273af8580322f46a66c5a71b78d716b01ac2fd946a135ad4bdf36d92025c"
related: []
---

## What happens

Witchy GF gives free and presale mints to users whose address one of two fixed keys has signed. Free mints are open; the presale is off, but the admin can reopen it. If a signer's account takes real code, its list stops: minters cannot make it vouch. The paid public sale needs none.

## Evidence

- [presaleMint](https://etherscan.io/address/0x1a5264e5b317729d6e12b6b22a16fa1af21fcfcf#code) reverts unless the signature over the caller recovers to one of the two constant signers.
- [This listed mint](https://etherscan.io/tx/0xc735323248454cbd44be430652758ea732494654af6346f1b430234ff49b7b4d) went through in October 2022; 4,439 of at most 7,889 tokens are minted.

## Reviewer notes

### Mechanism

presaleMint (lines 167-184) calls validateSignature (206-239), which hashes a fixed tag and the caller, recovers the signer with OpenZeppelin ECDSA and accepts FREE_SIGNER for one free token or PRESLAE_SIGNER for paid ones (221-233). Both are constants (103-104); there is no setter and the address is not a proxy. An empty recovery reverts in the library. The minter is the caller, so a signer cannot send the mint for it, and the minter cannot make the signer's account vouch: third-party.

State: slot 10 holds the three sale switches: free mints on, presale off, public sale on. The admin can change them with setSaleState (160-164). 4,439 tokens are minted; a mint must keep the total below 7,890. Both signers have no code. Someone refused a free mint can still pay for a public one, and the admin can mint to anyone with vipMint (149-153). The last listed mint found is of October 2022 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: a setter or upgrade for the keys: both are constants.
- Ruled out: covered by the public sale or vipMint: the first costs ETH and the second is the admin's choice.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that mints.
- Ruled out: locked funds: the admin withdraws ETH and tokens without a signature.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
