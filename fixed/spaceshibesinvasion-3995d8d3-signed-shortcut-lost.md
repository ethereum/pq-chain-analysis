---
id: spaceshibesinvasion-3995d8d3-signed-shortcut-lost
format: 2
title: SpaceShibes holders with real code lose relayed signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code, and that holder can still act by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  name: SpaceShibesInvasion
  code: verified
  code_url: https://etherscan.io/address/0x3995d8d37094b2d0c6d874192fe3331705d7768a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbfe9e1a7582df5663452d52bc422c8e6138fcf0e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; their signed relayed
  calls stop working.
evidence_level: source
checks:
- id: meta
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  lines:
  - 1956
  - 1959
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the user named in the call
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  lines:
  - 2006
  - 2014
  has: ecrecover(
  says: verify returns true only when ecrecover of the signed request equals the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  lines:
  - 1971
  - 1973
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  lines:
  - 1819
  - 1831
  has: sender = msg.sender;
  says: the acting user is the appended address only for self-calls, otherwise the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  line: 2203
  has: return ContextMixin.msgSender();
  says: _msgSender uses that rule
  for:
  - evidence-2
- id: transfer
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  line: 1565
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for its holder or an approved account, by direct call or relay
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approveall
  source: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  file: SpaceShibes.sol
  line: 1549
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the direct caller or the relayed user
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: prdx
  call: '0x556148562d5ddeb72545d7ec4b3ec8edc8f55ba7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  is: '0'
  says: the contract holds no PRDX, the token its upgrades charge
  for:
  - whose
- id: supply
  call: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  fn: totalSupply()(uint256)
  is: '2200'
  says: all 2,200 tokens are minted and held by their holders
  for:
  - notes
- id: owner
  call: '0x3995d8d37094b2d0c6d874192fe3331705d7768a'
  fn: owner()(address)
  is: '0xbFE9e1A7582Df5663452D52bC422C8e6138Fcf0e'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xbfe9e1a7582df5663452d52bc422c8e6138fcf0e'
  min: 978
  says: the owner is a live account that has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3995d8d3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpaceShibesInvasion NFT: executeMetaTransaction relays calls after ecrecover returns the named
    holder, no ERC-1271 path; holders who move to real code keep direct transfers and approvals. PQ-19 migration
    notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only signed path beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "5bfb65cbc221e536eaf6ff5418ec1899a10661ce4b79e7d796f17033886102eb"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the relay verifies by ecrecover only, direct transferFrom and setApprovalForAll remain, and the contract holds no ETH or PRDX"
  claims: "5bfb65cbc221e536eaf6ff5418ec1899a10661ce4b79e7d796f17033886102eb"
related: []
---

## What happens

SpaceShibes, an NFT collection, lets a holder transfer or approve tokens by a direct call, or by an ECDSA-signed request that anyone relays. A holder whose account takes real code loses the signed path only; direct calls keep working, and an EIP-7702 delegation still signs.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3995d8d37094b2d0c6d874192fe3331705d7768a#code) runs a call for userAddress only if ecrecover of the signed request returns that address.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x3995d8d37094b2d0c6d874192fe3331705d7768a#code) act for the direct caller when a call does not come through the relay.

## Reviewer notes

### Mechanism

executeMetaTransaction (SpaceShibes.sol, lines 1944-1977) builds a MetaTransaction from the user's nonce, requires verify() (lines 1999-2015: signer == ecrecover of the EIP-712 hash), then calls the contract itself with the function data and userAddress appended. _msgSender is overridden (line 2203) by ContextMixin.msgSender (lines 1814-1833), which reads the appended address only when msg.sender is the contract itself, else returns msg.sender. approve, setApprovalForAll, transferFrom and safeTransferFrom check _msgSender, so each relayed act is also open to the holder's own direct call. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so verify fails for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call; verify compares only the ecrecover result.
- Ruled out: owner functions reached by signature: onlyOwner checks msg.sender (line 2060), not _msgSender, so the relay cannot reach them; the owner 0xbfe9...cf0e is an account without code that has sent 978 transactions.
- Ruled out: funds held by the contract at stake: it holds 0 ETH and 0 PRDX at the block; other unpriced tokens were not read, so the card makes no claim that it holds nothing.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and the dossier lists no replay of a real transaction of this contract.
- Ruled out: state: all 2,200 tokens are minted (totalSupply) and upgrading is disabled; transfers and approvals stay live, with 18 calls in the 90 days to the block per the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
