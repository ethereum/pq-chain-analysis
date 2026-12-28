---
id: marsgenesiscore-46743920-fixed-signer
format: 2
title: 'MarsGenesisCore: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed land mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x467439207d53530505e5eb40edd6debbaff3e063'
  name: MarsGenesisCore
  code: verified
  code_url: https://etherscan.io/address/0x467439207d53530505e5eb40edd6debbaff3e063#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x467439207d53530505e5eb40edd6debbaff3e063'
  file: Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol
  line: 101
  has: address signer = _recoverSigner(hash, signature);
  says: mintLand recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x467439207d53530505e5eb40edd6debbaff3e063'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x467439207d53530505e5eb40edd6debbaff3e063'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x467439207d53530505e5eb40edd6debbaff3e063'
  file: Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol
  line: 102
  has: require(signer == _deployerAddress, "INVALID_SIGNATURE");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x467439207d53530505e5eb40edd6debbaff3e063'
  file: Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol
  line: 71
  has: _deployerAddress = msg.sender;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1'
  is: empty
  says: The default admin is an account without code.
  for:
  - notes
  - justification
  - what
- id: paused
  call: '0x467439207d53530505e5eb40edd6debbaff3e063'
  fn: paused()(bool)
  is: true
  says: Minting is paused at the block.
  for: [what, justification, notes]
- id: pause-guard
  source: '0x467439207d53530505e5eb40edd6debbaff3e063'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Pausable.sol'
  lines: [20, 27]
  has: 'require(!paused(), "ERC721Pausable: token transfer while paused");'
  says: The mint transfer hook enforces the pause.
  for: [what, justification, notes]
- id: unpause
  source: '0x467439207d53530505e5eb40edd6debbaff3e063'
  file: Users/mario/Development/MarsGenesis/Contract/contracts/ERC721Full.sol
  lines: [29, 32]
  has: require(hasRole(DEFAULT_ADMIN_ROLE, _msgSender()), "INVALID_ROLE");
  says: A default admin can unpause minting.
  for: [what, justification, notes]
- id: live-admin
  call: '0x467439207d53530505e5eb40edd6debbaff3e063'
  fn: getRoleMember(bytes32,uint256)(address)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', 0]
  is: '0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1'
  says: The account without code retains the default admin role.
  for: [what, justification, notes]
- id: supply
  call: '0x467439207d53530505e5eb40edd6debbaff3e063'
  fn: totalSupply()(uint256)
  is: 366
  says: Minted supply remains below the fixed cap of 10000.
  for: [notes]
- id: auction
  call: '0x467439207d53530505e5eb40edd6debbaff3e063'
  fn: auctionContract()(address)
  is: '0x7fbb661e4117463c9321a5f23eca0ccb17ae5d89'
  says: The mint hook has a configured auction contract.
  for: [notes]
- id: next-id-auction
  call: '0x7fbb661e4117463c9321a5f23eca0ccb17ae5d89'
  fn: landIdIsForSale(uint256)(bool)
  args: [366]
  is: false
  says: The next minted ID has no auction listing to cancel.
  for: [notes]
- id: "who-sends"
  source: "0x467439207d53530505e5eb40edd6debbaff3e063"
  file: "Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol"
  line: 93
  has: "require(hasRole(DEFAULT_ADMIN_ROLE, _msgSender()), \"INVALID_ROLE\");"
  says: "mintLand acts for its sender: buyers send it with the signature"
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
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MarsGenesisCore.sol fixes the mint signer in its constructor and uses ecrecover without a fallback; prepared state checks show the pause is admin-reopenable and supply remains below the cap."
  claims: "17ed57ed44ad4f42ac367bf5dc82879f4f3ebb237fa691c71c83391a783fc57d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "6b565e49d917d9bb07106e0f6890e727ccfb670f4344feba7a1c77010370373a"
related: []
---

## What happens

MarsGenesisCore's signed land minting is paused; an admin can reopen it. Its signer is fixed at deployment. If reopened after that account takes real code, its signatures fail. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mintLand](https://etherscan.io/address/0x467439207d53530505e5eb40edd6debbaff3e063#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x467439207d53530505e5eb40edd6debbaff3e063#code); the verified source has no function that writes it afterwards.

## Reviewer notes

### Mechanism

mintLand's non-promotional branch (MarsGenesisCore.sol:91–112) recovers the fixed deployer at lines 101–102. The Core constructor writes that signer at line 71; the similarly named AuctionBase field is separate. No setter or ERC-1271 branch exists. _mintLand reaches ERC721Pausable through the transfer hook. Under EIP-8151 a signer with real code fails recovery; delegation still works. Amended text: buyers need the key's signature and lose the signed land mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- paused is true; the default admin has no code and can call unpause. No other signed path bypasses the mint hook.
- Supply366 leaves room below10000; no external burn changes its relationship to the sequential counter. New coordinates and hashes remain possible. The current price derives from supply, with no fixed window. The configured auction returns false for next ID366, so its cancellation branch is not entered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds minting paused but admin-reopenable; corrects the constructor citation.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
