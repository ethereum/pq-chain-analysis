---
id: fadeawaybunnynft-b49b0a61-signed-shortcut-lost
format: 2
title: Relayed calls stop for NFT holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder or owner loses the relayed path by moving its own account to real code; direct calls stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  name: FadeAwayBunnyNFT
  code: verified
  code_url: https://etherscan.io/address/0xb49b0a61725a69f36f06c394720dea462e797fb4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8629ef55c1b36c2261f909f0191961ce4ba281f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders and the owner to call directly, not by relayed signature, once their accounts take real code.
evidence_level: source
checks:
- id: meta-entry
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 659
  has: function executeMetaTransaction(
  says: the relayed entry point; its body (659-693) has no pause, window or cap
  for:
  - evidence-1
  - what
- id: recover-user
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  lines:
  - 724
  - 725
  has: ecrecover(
  says: 'verify returns signer == ecrecover(...): the recovered address must equal the user named in the call'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 688
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the user's address appended
  for:
  - evidence-2
- id: sender-tail
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 381
  has: if (msg.sender == address(this)) {
  says: on a self-call the sender is read from the end of the call data
  for:
  - evidence-2
  - justification
  - what
- id: approve-sender
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 1546
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender, so for the signer in a relayed call and for the caller directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-sender
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 1566
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises _msgSender
  for:
  - evidence-2
  - what
- id: owner-sender
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 870
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner functions accept the owner by a relayed call or a direct one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: router-sender
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 2025
  has: require(msg.sender == routerAddress, "You are not Router");
  says: minting by the router checks msg.sender, which a relayed call cannot be
  for:
  - notes
- id: init-ctor
  source: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  file: contracts/NFT.sol
  line: 2035
  has: _initializeEIP712(_name);
  says: the EIP-712 domain is set in the constructor
  for:
  - notes
- id: live-code
  code: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  is: contract
  says: the contract has code at the block
  for:
  - what
- id: meta-sel
  selector: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed entry point
  for:
  - notes
- id: no-1271
  bytecode: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: domain
  call: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x2859f6613a23fafab3c49d51387eb66ce080280568f7fd0dab22b5aa25d1b79d'
  says: the signing domain is set for this collection, this address and chain 1, so relayed calls can run
  for:
  - what
- id: owner
  call: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  fn: owner()(address)
  args: []
  is: '0x8629ef55c1b36c2261f909f0191961ce4ba281f0'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x8629ef55c1b36c2261f909f0191961ce4ba281f0'
  is: empty
  says: the owner is an account without real code, so it can still sign relayed calls
  for:
  - notes
- id: router
  call: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  fn: routerAddress()(address)
  args: []
  is: '0x1fdf5a9153b2d3c5a087334f5b22c4c00269632d'
  says: the router is another address, not this contract, so a relayed call cannot mint
  for:
  - notes
- id: supply
  call: '0xb49b0a61725a69f36f06c394720dea462e797fb4'
  fn: totalSupply()(uint256)
  args: []
  is: 333
  says: 333 tokens have been minted, so holders use this collection
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b49b0a61, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Relayed calls stop for NFT holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NFT.sol 659-693) needs ecrecover == userAddress (724-725), no 1271; _msgSender (381) lets approve/transfer/onlyOwner run relayed or direct; domain set, supply 333"
  claims: "1543ce1f26ef47a95076f5e6a2ecde605bd2085ee2456d9c8efc4c5e6d194b8e"
related: []
---

## What happens

This NFT collection lets a holder or its owner act by an ECDSA-signed relayed call, or by calling the same functions directly. The relayed path has no pause and is set up at this address. If an account takes real code, its relayed calls fail; direct calls and an EIP-7702 delegation keep working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb49b0a61725a69f36f06c394720dea462e797fb4#code) needs the signature to recover the user named in the call; no ERC-1271 check.
- [A relayed call](https://etherscan.io/address/0xb49b0a61725a69f36f06c394720dea462e797fb4#code) acts as that user in transfers, approvals and owner functions, which also take direct calls.

## Reviewer notes

### Mechanism

executeMetaTransaction (NFT.sol 659-693) builds a MetaTransaction from the user's nonce, the user address and the call data, and requires verify (715-731): userAddress != 0 and ecrecover over the EIP-712 hash equals userAddress. It then raises the nonce (678) and calls itself with the call data plus userAddress appended (687-688). _msgSender (2108-2115) returns that appended address when msg.sender is the contract (381), so approve, setApprovalForAll, transferFrom, safeTransferFrom and the onlyOwner functions (870) act for the signer. Each is also callable directly. No pause, window or cap sits on the path; the domain separator is set once in the constructor (2035). totalSupply is 333 at the block, so holders rely on it; the owner is an account without real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature in the source, and the code lacks 1626ba7e.
- Ruled out: a relayed mint: delegatedMintTo and createFadeAwayBunny check msg.sender against routerAddress (2025), which in a relayed call is the contract itself, and routerAddress is not this contract.
- Ruled out: an unused implementation: the address is not a proxy target; its constructor sets the domain and it has minted tokens.
- Ruled out: a pause or closed window: none exists in the source; the only guards are the signature, the per-user nonce and the inner function's own checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
