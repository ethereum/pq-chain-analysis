---
id: unusualgs-089045a7-fixed-signer
format: 2
title: Unusual Gs allow-list mint fails if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allow-list mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  name: UnusualGs
  code: verified
  code_url: https://etherscan.io/address/0x089045a72b70b05ec22ea4be23ebc07768fb3e7f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2743
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Withdraw the ETH before moving the owner account to real code; allow-list signatures stop counting after
  that.
evidence_level: source
checks:
- id: recover
  source: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  file: contracts/Base_ERC721a.sol
  line: 96
  has: address signerAddress = ECDSA.recover(digest, signature);
  says: the allow-list signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  file: contracts/Base_ERC721a.sol
  line: 98
  has: require(CONTRACT_OWNER == signerAddress, "Invalid signature");
  says: the recovered signer must be CONTRACT_OWNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  file: contracts/Base_ERC721a.sol
  lines:
  - 22
  - 29
  has: CONTRACT_OWNER = msg.sender;
  says: CONTRACT_OWNER is set to the deployer in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  fn: CONTRACT_OWNER()(address)
  args: []
  is: '0x798d34da3621f40325e5f3b8594e208154a8f175'
  says: the owner key at the block
  for:
  - justification
- id: ownercode
  code: '0x798d34da3621f40325e5f3b8594e208154a8f175'
  is: empty
  says: the owner account has no code today
  for:
  - justification
- id: presale
  call: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  fn: PRE_SALE()(bool)
  args: []
  is: 'true'
  says: the allow-list sale is open
  for:
  - what
- id: publicsale
  call: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  fn: PUBLIC_SALE()(bool)
  args: []
  is: 'true'
  says: the public sale is open
  for:
  - what
- id: mintfn
  source: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  file: contracts/Base_ERC721a.sol
  lines:
  - 69
  - 75
  has: require(msg.value >= PRICE, "insufficient funds");
  says: the public mint takes no signature and charges PRICE
  for:
  - what
- id: withdraw
  source: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  file: contracts/Base_ERC721a.sol
  lines:
  - 50
  - 53
  has: payable(CONTRACT_OWNER).transfer(address(this).balance);
  says: the owner withdraws the whole balance to itself with a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  is: '1520000000000000000'
  says: the contract holds 1.52 ETH
  for:
  - what
- id: tx
  tx: '0xe69452e333aeb63d7cf0431b685e5d7a3fbbe4de2097e481d666c5827cefdc09'
  to: '0x089045a72b70b05ec22ea4be23ebc07768fb3e7f'
  ok: true
  says: an allow-list mint succeeded
  for:
  - evidence-3
- id: "who-sends"
  source: "0x089045a72b70b05ec22ea4be23ebc07768fb3e7f"
  file: "contracts/Base_ERC721a.sol"
  line: 65
  has: "_safeMint(msg.sender, quantity);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-089045a7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UnusualGs (verified): the allow-list mint accepts only an ECDSA signature from CONTRACT_OWNER,
    set in the constructor with no setter; if that account takes real code, allow-list mints stop (the public mint
    needs no signature but costs more): migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW; impact
    funds-locked since withdraw sends the 1.52 ETH by a 2,300-gas transfer to the owner. The refuter agreed. Reader:
    no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature requires ECDSA.recover == CONTRACT_OWNER (Base_ERC721a.sol:96-98), set only in the constructor (:28); withdraw uses transfer (:52); tx 0xe694 calls mintAllowList"
  claims: "7c5ec5c946e07e6eaa9518d85637858ff76e1bbbf7e7a1c3a5e80b20ef9176da"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the money is the owner''s mint proceeds, and only the owner sends withdraw (Base_ERC721a.sol 50-53, caller check on CONTRACT_OWNER), which pushes the balance to the owner itself: its own transaction runs or warms its code, so the 2,300-gas push does not lock (the owner''s ruling on #3455); buyers'' allow-list mints only revert with a refund, and the public mint stays open.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the allow-list mint pays in the same call, the 1.52 ETH is the owner's own and withdrawn by it unsigned; buyers have the public mint at a higher price; third-party holds."
  claims: "088811a821b8f47075a43bdc65e0dc4be0f61e9f4a3762565c6ef487a3afea2e"
related: []
---

## What happens

This NFT sale mints at the allow-list price only with an ECDSA signature from its owner, a key set at deployment. If its account takes real code, that mint stops and allow-listed buyers can't make it vouch. Both sales are open; the public mint costs more and needs no signature.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x089045a72b70b05ec22ea4be23ebc07768fb3e7f#code) recovers the signer with ECDSA and requires it to equal CONTRACT_OWNER, set only in the constructor.
- [withdraw](https://etherscan.io/address/0x089045a72b70b05ec22ea4be23ebc07768fb3e7f#code) sends the whole balance to CONTRACT_OWNER with transfer, which forwards 2,300 gas.
- [An allow-list mint](https://etherscan.io/tx/0xe69452e333aeb63d7cf0431b685e5d7a3fbbe4de2097e481d666c5827cefdc09) succeeded with the owner's signature.

## Reviewer notes

### Mechanism

mintAllowList (Base_ERC721a.sol, lines 55-67) requires PRE_SALE, then _verifySignature (lines 77-101) builds an EIP-712 digest of AllowList(address allow), requires the caller to be that address and the signature to differ from the previous one, recovers the signer with OpenZeppelin ECDSA.recover (line 96) and requires it to equal CONTRACT_OWNER (line 98). CONTRACT_OWNER is assigned only in the constructor (line 28) to the deployer; no function writes it. At the block CONTRACT_OWNER is 0x798d34da3621f40325e5f3b8594e208154a8f175, an account with no code and nonce 17, the only address the dossier's recoveries returned (47 times, last at block 16,149,712). PRE_SALE and PUBLIC_SALE are both true; mint() (lines 69-75) mints at the higher price with no signature. withdraw() (lines 50-53) is owner-only and sends the balance with transfer (2,300 gas); the contract holds 1.52 ETH of mint proceeds. Under EIP-8151 an owner account with real code stops recovering, so allow-list mints revert; an EIP-7702 delegation keeps working. Amended text: allowlisted buyers need the key's signature and lose the allow-list mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The ETH is the owner's: it sends its own withdrawal, so its wallet can run first and take the 2,300 gas; impact is liveness for that reason.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _verifySignature has none (lines 77-101).
- Ruled out: a setter for CONTRACT_OWNER: its only assignment is in the constructor (line 28); the contract is not a proxy.
- Ruled out: a direct-call equivalent of the allow-list mint: the public mint is open but charges the higher PRICE, not the allow-list price.
- Ruled out: a failure with nobody migrating: ECDSA.recover forwards all gas to the precompile, and the dossier lists no replays.
- Ruled out: use: no calls in the 90 days to the block; the signed path is dormant but open, since both sale flags are true and the owner can toggle them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
