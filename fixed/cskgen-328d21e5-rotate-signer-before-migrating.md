---
id: cskgen-328d21e5-rotate-signer-before-migrating
format: 2
title: 'CSKGen: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every mint window ended in 2023, so the NFT mint reverts. The admin can set new ones; then real code breaks mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  name: CSKGen
  code: verified
  code_url: https://etherscan.io/address/0x328d21e542c982cebc009283d53362bdb2a920b3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  file: contracts/CSKGen.sol
  line: 257
  has: address signer = _verify(info);
  says: genToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  file: contracts/CSKGen.sol
  line: 258
  has: require(signer == signWallet, "not signed");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  file: contracts/CSKGen.sol
  line: 135
  has: function setSignWallet
  says: setSignWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  fn: signWallet()(address)
  is: '0xf12cd914a5e1c74408014b83022ba16f8e95711a'
  says: The signer it keeps in storage is 0xf12cd914a5e1c74408014b83022ba16f8e95711a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf12cd914a5e1c74408014b83022ba16f8e95711a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-path
  source: '0x328d21e542c982cebc009283d53362bdb2a920b3'
  file: contracts/CSKGen.sol
  line: 214
  has: nftCore.mint(msg.sender, results, INFTCORE.MintType.Mint);
  says: genToken's state change is the mint call to its NFT core
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-permission
  source: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  file: contracts/CSKNFT.sol
  line: 295
  has: require(cskGen == _msgSender(), "permission denied");
  says: The NFT's mint accepts only the gen its cskGen names
  for:
  - what
  - evidence-1
  - notes
- id: gen-wiring
  call: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  fn: cskGen()(address)
  is: '0x9e0d557041c9ef5eed9c2a10db28b449d41aafc1'
  says: The NFT's cskGen is another copy of the gen at the block, so this gen's mint calls revert on the permission check too
  for:
  - what
  - evidence-1
  - notes
- id: mint-window
  source: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  file: contracts/CSKNFT.sol
  line: 302
  has: require(block.timestamp <= mintDates.MINT_END_DATE, "ended.");
  says: The NFT's mint requires its window to be open (the same shape guards the whitelist and waitlist branches)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: windows-ended
  call: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  fn: mintDates()(uint256,uint256,uint256,uint256,uint256,uint256)
  is: [1687618800, 1687633199, 1687633200, 1687651199, 1687651200, 1687662000]
  says: Every window (whitelist, waitlist, mint) ended on 2023-06-25, so the NFT's mint reverts at the block
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: periods-setter
  source: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  file: contracts/CSKNFT.sol
  lines:
  - 241
  - 248
  has: function setPeriods(
  says: A TIMELOCK_DEV_ROLE holder can set new windows and reopen the mint
  for:
  - what
  - action
  - evidence-2
  - notes
- id: gen-setter
  source: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  file: contracts/CSKNFT.sol
  lines:
  - 349
  - 353
  has: function setCSKGen(address newCSKGen) public onlyRole(TIMELOCK_DEV_ROLE) {
  says: A TIMELOCK_DEV_ROLE holder can point the NFT's cskGen back at this copy
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin-role
  call: '0x0d7d3a744da812c51b489e0b2e5b88fc38a84256'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd7e32913932a04e9d13c490bfbabbff848dec706'
  is: true
  says: The NFT's deployer 0xd7e32913932a04e9d13c490bfbabbff848dec706 holds its DEFAULT_ADMIN_ROLE, so it can grant TIMELOCK_DEV_ROLE
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-code
  code: '0xd7e32913932a04e9d13c490bfbabbff848dec706'
  is: empty
  says: 'the admin''s account has no code: an ECDSA key controls it'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-live
  nonce: '0xd7e32913932a04e9d13c490bfbabbff848dec706'
  min: 1
  says: The admin's account has sent transactions, so it can grant the role
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: genToken checks ECDSA.recover against stored signWallet (lines 257-258), with no 1271 path. setSignWallet is callable by TIMELOCK_DEV_ROLE, held by the live timelock 0xb4a2\u20262757. The signer has no code."
  claims: "c5ba1254f8906893451f64022eb6e7435f37312432ecf188cdcf63d5270a58e8"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The NFT's mint (CSKNFT.sol:290) needs open windows (line 302, all ended 2023-06-25) and its wired gen (line 295) is 0x9e0d5570, not this copy; the NFT admin can setPeriods (line 241) and setCSKGen (line 349)."
  claims: "261643602f9d8e617b7ee8ffabe39810892e51f1e70d742c16c4717d6ab7f296"
related: []
---

## What happens

CSKGen checks the stored signer's ECDSA signature for genToken mints, but the NFT it mints to ended its windows (2023) and now serves another gen copy. The NFT admin can set new windows and rewire; then real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [genToken](https://etherscan.io/address/0x328d21e542c982cebc009283d53362bdb2a920b3#code) recovers the signature with ECDSA against the stored signer; its mint call (line 214) lands in the NFT's [mint](https://etherscan.io/address/0x0d7d3a744da812c51b489e0b2e5b88fc38a84256#code), which accepts only its wired gen (line 295) inside its windows (line 302).
- [setSignWallet](https://etherscan.io/address/0x328d21e542c982cebc009283d53362bdb2a920b3#code) changes the signer; [setPeriods and setCSKGen](https://etherscan.io/address/0x0d7d3a744da812c51b489e0b2e5b88fc38a84256#code) set new windows and rewire the gen, both TIMELOCK_DEV_ROLE.
- Every NFT window ended on 2023-06-25 and its cskGen is [0x9e0d…afc1](https://etherscan.io/address/0x9e0d557041c9ef5eed9c2a10db28b449d41aafc1). The NFT's admin is [0xd7e3…c706](https://etherscan.io/address/0xd7e32913932a04e9d13c490bfbabbff848dec706), an account without code.

## Reviewer notes

### Mechanism

genToken (contracts/CSKGen.sol, line 251) recovers a signer on line 257 and tests it on line 258 against the signer it keeps in storage (signWallet() returns 0xf12cd914a5e1c74408014b83022ba16f8e95711a). Neither isValidSignature selector is in the code, so that account is never asked. setSignWallet (contracts/CSKGen.sol, line 135) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the NFT's mint (CSKNFT.sol, line 290) requires its windows (line 302; all ended 2023-06-25) and admits only its wired gen (line 295), which is 0x9e0d5570, not this copy. The NFT's admin, an account without code that has sent transactions, can grant TIMELOCK_DEV_ROLE and then set new windows and rewiring (lines 241, 349); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended NFT mint windows and this copy's lost gen wiring, and the NFT admin's way to reopen both; migration notice and rating stand.
