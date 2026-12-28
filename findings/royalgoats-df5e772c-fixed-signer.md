---
id: royalgoats-df5e772c-fixed-signer
format: 2
title: 'RoyalGoats: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  name: RoyalGoats
  code: verified
  code_url: https://etherscan.io/address/0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9eb8794308cbdac49d6071bc3a1d3086d1718caa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  file: contracts/RoyalGoats.sol
  line: 151
  has: address signer = ecrecover(hash, v, r, s);
  says: mintAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  file: contracts/RoyalGoats.sol
  line: 153
  has: 'require(signer == signerAccount, "ECDSA: invalid signature");'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  file: contracts/RoyalGoats.sol
  line: 36
  has: signerAccount = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xec9a385df79fd5e329601a4800928aa8ee156fa2'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  file: contracts/RoyalGoats.sol
  line: 123
  has: "require(isAllowlistSaleOpen(), \"Allowlist sale not open yet\");"
  says: mintAllowlist runs only while the allowlist sale is open
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-open
  source: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  file: contracts/RoyalGoats.sol
  line: 94
  has: "return mintTimestampAllowlist == 0 ? false : (block.timestamp >= mintTimestampAllowlist);"
  says: The sale is closed while its start time is 0
  for:
  - what
  - notes
- id: sale-time
  call: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  fn: mintTimestampAllowlist()(uint256)
  is: '0'
  says: The allowlist start time is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: public-closed
  call: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  fn: isPublicSaleOpen()(bool)
  is: 'false'
  says: The unsigned public sale is closed too
  for:
  - notes
- id: sale-setter
  source: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  file: contracts/RoyalGoats.sol
  lines:
  - 97
  - 99
  has: "function setMintingTime(uint256 _public, uint256 _allowlist) external onlyOwner {"
  says: The owner can set the start time
  for:
  - what
  - evidence-2
  - notes
- id: supply
  call: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  fn: totalSupply()(uint256)
  is: '1001'
  says: 1,001 of 10,000 tokens exist
  for:
  - notes
- id: owner
  call: '0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a'
  fn: owner()(address)
  is: '0x9eb8794308cbdac49d6071bc3a1d3086d1718caa'
  says: The owner can reopen the allowlist sale
  for:
  - what
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x9eb8794308cbdac49d6071bc3a1d3086d1718caa'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x9eb8794308cbdac49d6071bc3a1d3086d1718caa'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
- id: "who-sends"
  source: "0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a"
  file: "contracts/RoyalGoats.sol"
  line: 149
  has: "bytes32 hashStruct = keccak256(abi.encode(keccak256(\"Data(address target)\"), msg.sender));"
  says: "mintAllowlist acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowlist requires ecrecover==signerAccount (RoyalGoats.sol:151-153), written only at deployment (:36); allowlist start 0, owner EOA can setMintingTime"
  claims: "7f2b3e28515c808769f569d845f700123dd559afed6451dd0e786614ef2b6233"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "fc91684d58f43a72bbb0b6ccb7322b7f5f65cd53bf70094af7e3bbb00d4baddd"
related: []
---

## What happens

RoyalGoats' allowlist mint, its only signed function, is closed: its start time is unset. The owner can set it; then allowlist mints need an ECDSA signature of the signer fixed at deployment, and fail if that signer takes real code. Allowlisted buyers cannot make it vouch.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a#code) runs only in the open allowlist sale and checks an ECDSA signature of the signer fixed at deployment.
- [setMintingTime](https://etherscan.io/address/0xdf5e772cd2b066172e27a3f7a6f23c460a3b964a#code) sets the sale start times; only the owner can call it.
- The allowlist start time is 0; the owner is [0x9eb8…8caa](https://etherscan.io/address/0x9eb8794308cbdac49d6071bc3a1d3086d1718caa), an account without code.

## Reviewer notes

### Mechanism

mintAllowlist (contracts/RoyalGoats.sol, line 143) recovers a signer on line 151 and tests it on line 153 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAccount is written on line 36 of contracts/RoyalGoats.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintTimestampAllowlist() is 0, so isAllowlistSaleOpen (RoyalGoats.sol, line 94) is false and mintAllowlist (line 123) reverts; isPublicSaleOpen() is false too. Supply leaves room (1,001 of 10,000). The owner, an account without code that has sent transactions, can reopen it with setMintingTime (line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset allowlist start time and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
