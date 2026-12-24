---
id: steak-dcc2b586-signed-shortcut-lost
format: 2
title: Steak holders lose signed relayed calls if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; direct transfers and approvals still work, so nothing
  locks.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  name: Steak
  code: verified
  code_url: https://etherscan.io/address/0xdcc2b586edac6e5360d67c2bef85009072e83b7d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to transfer and approve by direct calls, not signed relayed ones, once their accounts take
  real code.
evidence_level: source
checks:
- id: relay
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1764
  - 1770
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public, with no owner gate or pause
  for:
  - evidence-1
  - what
- id: relayverify
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1777
  - 1780
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay reverts unless the signature verifies for the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1828
  - 1835
  has: ecrecover(
  says: verify compares the address ecrecover returns with the named user, and nothing else
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nozero
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  line: 1827
  has: require(signer != address(0)
  says: the relay refuses the zero address as user
  for:
  - notes
- id: relayrun
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1792
  - 1794
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay then calls this contract with the user appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1906
  - 1908
  has: return ContextMixin.msgSender();
  says: the token functions read the sender through msgSender
  for:
  - evidence-2
  - what
- id: directsender
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1645
  - 1655
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller
  for:
  - evidence-2
- id: transfer
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1102
  - 1111
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1085
  - 1090
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relaytest
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x1F7f222C33E868a82246972160729C1bD13FAf62'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x73e8dd08abc89cc031021313f5818e295dd0edc0f0a90e2dcacba244a033e854'
  - '0x3d435f465eb427a0d9779084b5ae2c790d7dee01ea9cd869c49accfa78687181'
  - 27
  is: 0x
  says: at the block a setApprovalForAll signed by a test key is accepted by the relay (read-only call)
  for:
  - what
- id: relaywrong
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x73e8dd08abc89cc031021313f5818e295dd0edc0f0a90e2dcacba244a033e854'
  - '0x3d435f465eb427a0d9779084b5ae2c790d7dee01ea9cd869c49accfa78687181'
  - 27
  reverts_with: Signer and signature do not match
  says: the same signature is refused for another user
  for:
  - what
- id: holder
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x8485635Aa3F6a0898276de1856BDcCD566a67AF0'
  says: the holder of token 1 at the block
  for:
  - notes
- id: directrun
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  data: '0x23b872dd0000000000000000000000008485635aa3f6a0898276de1856bdccd566a67af0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8485635Aa3F6a0898276de1856BDcCD566a67AF0'
  is: 0x
  says: at the block the holder of token 1 can transfer it by a direct call (read-only call)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: totalSupply()(uint256)
  is: 1337
  says: 1,337 tokens exist at the block
  for:
  - what
- id: cap
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  line: 1858
  has: uint public constant maxSteaks = 1337;
  says: the collection is capped at 1,337 tokens by a constant
  for:
  - what
- id: mintsrc
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1919
  - 1928
  has: require(publicKey == ecrecover(salt, v, r, s), "Unverified");
  says: mint checks the cap, then a signature of the constant key
  for:
  - notes
- id: mintcapped
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: mint(uint256,uint8,bytes32,bytes32,bytes32)()
  args:
  - 1
  - 27
  - '0x73e8dd08abc89cc031021313f5818e295dd0edc0f0a90e2dcacba244a033e854'
  - '0x3d435f465eb427a0d9779084b5ae2c790d7dee01ea9cd869c49accfa78687181'
  - '0x73e8dd08abc89cc031021313f5818e295dd0edc0f0a90e2dcacba244a033e854'
  reverts_with: Not that many steaks left!
  says: a mint of one token reverts on the cap at the block
  for:
  - notes
- id: reservecap
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1930
  - 1935
  has: require(total + amount <= maxSteaks
  says: the owner's reserve has the same cap
  for:
  - notes
- id: burnowner
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 2013
  - 2015
  has: onlyOwner {
  says: the burn that burn() reaches is owner-only
  for:
  - notes
- id: eatsrc
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1957
  - 1965
  has: if (burnEnabled == 1) {
  says: eat burns a token only when burning is enabled
  for:
  - notes
- id: toggles
  source: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  file: Steak.sol
  lines:
  - 1976
  - 1982
  has: function toggleBurning() public onlyOwner {
  says: only the owner enables eating or burning
  for:
  - notes
- id: eating
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: eatingEnabled()(uint256)
  is: 0
  says: eating is off at the block
  for:
  - notes
- id: burning
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: burnEnabled()(uint256)
  is: 0
  says: burning is off at the block
  for:
  - notes
- id: owner
  call: '0xdcc2b586edac6e5360d67c2bef85009072e83b7d'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block
  for:
  - notes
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
- who: r-dcc2b586, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "665083ff00ac385cd38d0445d3ea7df5a4323401b7c1640d37fb18a299240dfe"
related: []
---

## What happens

A Steak holder can sign a transfer or approval that anyone submits. This open relay requires the recovered signer to be the holder. If that account takes real code, the relay refuses it unless the account vouches. Direct calls keep working. All 1,337 tokens are minted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdcc2b586edac6e5360d67c2bef85009072e83b7d#code) runs a call for a named user only when ecrecover returns that user.
- [transferFrom](https://etherscan.io/address/0xdcc2b586edac6e5360d67c2bef85009072e83b7d#code) and setApprovalForAll also act for the direct caller, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1764-1798) takes a user, a call and a signature, requires verify (1820-1836), which compares ecrecover's answer with the named user, advances that user's nonce, then calls this contract with the user appended. msgSender (1645-1655) reads that user on a self-call and msg.sender otherwise, so transfers and approvals act for the signer through the relay and for the caller directly. Anyone can submit the relayed call, the signer included, so an account that vouches is covered by the amended text; no unfixed reason applies.

The row's old lead, the constant publicKey checked in mint (1926), is closed for good. mint and reserve require total + amount <= 1,337 (1923, 1933) and totalSupply is 1,337. Supply falls only by a burn: burn ends in an onlyOwner _burn (2013), and eat needs eatingEnabled == 1, and burnEnabled == 1 to burn (1960-1963). Both are 0, their toggles are onlyOwner, the owner is the zero address, and the relay refuses the zero address as user (1827), so nobody passes onlyOwner. The code is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the fixed mint key as the issue: every token is minted, no live owner can enable burning, and a mint of one token reverts on the cap before the signature is read. A mint of amount 0 passes the cap but creates no token (the loop at 1911 runs zero times).
- Ruled out: an ERC-1271 path in the relay: verify only compares the recovered address with the named user (lines 1828-1835).
- Ruled out: a closed relay: executeMetaTransaction has no pause or owner gate, and at the block a call signed by a fresh test key goes through in a read-only call, while the same signature for another user is refused.
- Ruled out: a signature relied on earlier and checked later: the relay checks and spends it in the same call (1777-1783).
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: a holder locked out of a token: transfers and approvals read _msgSender, which is the caller on a direct call; a direct transfer of token 1 by its holder goes through in a read-only call at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
