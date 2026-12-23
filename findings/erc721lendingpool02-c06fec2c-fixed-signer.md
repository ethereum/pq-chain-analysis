---
id: erc721lendingpool02-c06fec2c-fixed-signer
format: 2
title: FLUF lending pool stops lending if its valuation key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed valuation key''s account takes real code, borrowing stops; borrower and lender cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  name: ERC721LendingPool02
  code: verified
  code_url: https://etherscan.io/address/0x897cfdbab0746967237a0a906b2c0f7dbe866661#code
  proxy_of: '0x897cfdbab0746967237a0a906b2c0f7dbe866661'
  copies: 1
  upgradeable: 'no'
  admin: '0xa2c9706ae2cb879bf2d400694727a43cba79d094'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Open a new pool with another valuation key before this key's account takes real code; this pool cannot replace
  it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  file: ERC721LendingPool02.sol
  line: 1350
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the valuation signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  file: ERC721LendingPool02.sol
  lines:
  - 1561
  - 1569
  has: _valuationSigner,
  says: borrow requires the recovered address to equal the stored _valuationSigner
  for:
  - evidence-1
  - justification
  - what
- id: only-init
  source: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  file: ERC721LendingPool02.sol
  line: 1460
  has: _valuationSigner = valuationSigner;
  says: the only write of _valuationSigner, inside initialize
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the pool is initialized, so initialize cannot run again
  for:
  - action
  - justification
  - upgradeable
  - what
- id: clone
  code: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone whose target is fixed in its code
  for:
  - action
  - justification
  - upgradeable
  - what
- id: no-upgrade
  selector: '0x897cfdbab0746967237a0a906b2c0f7dbe866661'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - justification
  - upgradeable
  - what
- id: signer
  call: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  fn: _valuationSigner()(address)
  is: '0x6C42f568a9D8A42f0672C6B01021c8aEC8981C5F'
  says: the valuation key is set
  for:
  - what
- id: signer-code
  code: '0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f'
  is: empty
  says: the valuation key's account has no code today
  for:
  - justification
- id: collection
  call: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  fn: _supportedCollection()(address)
  is: '0xCcc441ac31f02cD96C153DB6fd5Fe0a2F4e6A68d'
  says: the collateral collection
  for:
  - what
- id: collection-name
  call: '0xccc441ac31f02cd96c153db6fd5fe0a2f4e6a68d'
  fn: name()(string)
  is: FLUF
  says: the collateral collection is FLUF
  for:
  - notes
- id: currency
  call: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  fn: _supportedCurrency()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool lends WETH
  for:
  - what
- id: fund-source
  call: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  fn: _fundSource()(address)
  is: '0xA2C9706AE2cB879BF2d400694727A43CBa79D094'
  says: loans are paid from this address
  for:
  - evidence-2
  - what
  - whose
- id: owner
  call: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  fn: owner()(address)
  is: '0xA2C9706AE2cB879BF2d400694727A43CBa79D094'
  says: the fund source is the pool's owner
  for:
  - evidence-2
  - what
  - whose
- id: fund-pull
  source: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  file: ERC721LendingPool02.sol
  lines:
  - 1620
  - 1624
  has: _fundSource,
  says: borrow pays the loan from the fund source to the borrower
  for:
  - what
  - whose
- id: fund-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xA2C9706AE2cB879BF2d400694727A43CBa79D094'
  is: '0'
  says: the owner, the fund source, holds no WETH
  for:
  - evidence-2
  - what
  - whose
- id: money
  source: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  file: ERC721LendingPool02.sol
  lines:
  - 1612
  - 1615
  has: '"not enough money"'
  says: borrow requires the loan to be below the fund source's WETH balance
  for:
  - evidence-2
  - what
- id: withdraw-erc20
  source: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  file: ERC721LendingPool02.sol
  lines:
  - 1771
  - 1776
  has: IERC20(currency).transfer(owner(), amount);
  says: tokens in the pool leave to the owner by an owner-only withdraw
  for:
  - whose
- id: not-paused
  call: '0xc06fec2c21037e320b18d542ca97e4c1ab003d78'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused
  for:
  - what
- id: "who-sends"
  source: "0x897cfdbab0746967237a0a906b2c0f7dbe866661"
  file: "ERC721LendingPool02.sol"
  lines: [1549, 1554]
  has: ") external nonReentrant whenNotPaused returns (bool) {"
  says: "borrow is external: the borrower sends it with the valuation signature"
  for:
  - what
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c06fec2c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/unfixed: the card lacks unfixed; borrowers send borrow (msg.sender == tx.origin gate)
    and the never-used valuation key cannot vouch in their call, so it should say unfixed: no-vouch'
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC721LendingPool02 (clone, not upgradeable): new loans need a valuation signature from a key only
    initialize sets; the loaned WETH is the owner''s own (fund source = owner) and repaying needs no signature;
    dormant (owner holds 0 WETH) but not closed. PQ-17 INFORMATIONAL, covered (no unfixed). The refuter asked for
    no-vouch (the borrower sends borrow and the valuation key cannot run first); the reader kept the author''s reading
    because the owner''s PQ-17 ruling of 2026-12-19 counts the operator''s own money as covered, as on Hook (bef1de49)
    and TIFDAO (5879c8aa). An owner may want to rule on this case.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ERC721LendingPool02 (clone, not upgradeable): new loans need a valuation signature from a key only initialize sets; the loaned WETH is the owner's own"
  claims: "d247581f59ca4d5bf203236b92b289c3be127903a21f83370944f7cfdfd9fb18"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the borrower sends borrow; _valuationSigner is written only in initialize; nothing shows the pool owner holds that key; dormant at 0 WETH"
  claims: "06f21afd5a20c45e94c1baebf2c5e679c1b4f28cdbe2bd4580df1d4774298b0b"
related: []
---

## What happens

This pool lends its owner's WETH against a FLUF NFT only when a fixed valuation key has signed the NFT's price. If the key's account takes real code, borrowers lose the loan and the owner the lending; neither can make the key vouch or replace it. The owner holds no WETH now, so no loan passes.

## Evidence

- [borrow](https://etherscan.io/address/0xc06fec2c21037e320b18d542ca97e4c1ab003d78#code) recovers the valuation signature with ecrecover and requires it to equal _valuationSigner, set only in initialize.
- The pool lends from its [owner](https://etherscan.io/address/0xa2c9706ae2cb879bf2d400694727a43cba79d094), which holds no WETH at this block, so borrow cannot pass its balance check.

## Reviewer notes

### Mechanism

borrow (lines 1549-1667) calls VerifySignaturePool02.verify with the stored _valuationSigner (line 1566); verify (line 1340) compares recoverSigner's result, a plain ecrecover (line 1350), with that address, and reverts 'fake valuation provided' otherwise. _valuationSigner is written only in initialize (line 1460), an initializer already run here (slot 0 is 1). The address is an EIP-1167 clone whose target is fixed in its code, and the implementation has no upgradeTo. On success borrow pulls WETH from _fundSource, which is the owner, to the borrower (lines 1620-1624). repay, flashLoan and the owner/control-plane withdraw functions check no signature, so open loans can still be repaid and the NFTs released. Amended text: the borrower sends borrow with the key's signature. The pool's owner lends its own WETH, but the key is another account and nothing shows that one party holds both, so neither the borrower nor the owner is shown able to make it vouch: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the valuation key: verify has none (lines 1329-1341).
- Ruled out: a setter for the key: _valuationSigner is assigned only at line 1460 in initialize, and the implementation has no upgradeTo selector.
- Ruled out: the key being unset or a contract: _valuationSigner is 0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f, an account with no code and nonce 0.
- Ruled out: dormancy closing the path for good: the pool is not paused, and the owner, an account with nonce 39, can fund it again; its WETH balance is 0 and its allowance to the pool is 1e26.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
