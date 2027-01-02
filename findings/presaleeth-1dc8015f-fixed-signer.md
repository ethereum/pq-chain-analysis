---
id: presaleeth-1dc8015f-fixed-signer
format: 2
title: 'PresaleEth: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  name: PresaleEth
  code: verified
  code_url: https://etherscan.io/address/0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f#code
  copies: 2
  family: '00c5c540d55024d899ce251ac205b37f'
  upgradeable: 'no'
  admin: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  file: contracts/PresaleEth.sol
  line: 70
  has: address signer = ethSignedMessageHash.recover(signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  file: contracts/PresaleEth.sol
  line: 71
  has: return signer == signerAddress;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  file: contracts/PresaleEth.sol
  line: 52
  has: signerAddress = signerAddress_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x976ea74026e726554db657fa54763abd0c3a0aa9'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  file: 'PresaleEth.sol'
  line: 135
  has: 'function depositUSDT(uint256 amount, address referrer, bytes memory signature) external whenNotPaused {'
  says: 'depositUSDT reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: depositUSDT is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  file: 'PresaleEth.sol'
  lines: [117, 119]
  has: 'function unpause() external onlyOwner { require(stages.length > 0, "one_stage_need_to_be_added_before_unpause_error"); _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  fn: 'owner()(address)'
  is: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f'
  file: 'PresaleEth.sol'
  line: 145
  has: 'function depositCoin(address referrer, bytes memory signature) public payable whenNotPaused {'
  says: 'depositCoin, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: "who-sends"
  source: "0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f"
  file: "contracts/PresaleEth.sol"
  line: 138
  has: "(uint256 chargeBack, uint256 spendedValue) = _depositChecksAndEffects(usdtToken, msg.sender, amount, 2);"
  says: "depositUSDT acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f"
  file: "contracts/PresaleEth.sol"
  line: 122
  has: "function rescueFunds(IERC20 token, uint256 amount) external onlyOwner {"
  says: "the owner withdraws the ETH held"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositUSDT is shut at the block (paused() read; PresaleEth.sol:135); the owner can reopen it with unpause (line 117); recovery against the signer, no 1271 selector."
  claims: "201a275c7457ea80cc26d086b4e95d6ecdbbc59fe305c84202627c4e2e9fc907"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "0f9ca7be68a8456be8fbfcd2d399bcfbf47e72286339a370aacc9ee870e2e64a"
related: []
---

## What happens

PresaleEth's depositUSDT checks the ECDSA signature of a signer fixed at deployment, and at the block depositUSDT is shut: the presale is paused. The owner can unpause it; then a signer that takes real code breaks depositUSDT. Presale buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the presale is paused; the owner can unpause it with [unpause](https://etherscan.io/address/0x1dc8015ffff1c43ca2507e091dbd4baa051bee3f#code).
- The address recovered in its latest signature check on record is [0x976e…0aa9](https://etherscan.io/address/0x976ea74026e726554db657fa54763abd0c3a0aa9), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

verify (contracts/PresaleEth.sol, line 65) recovers a signer on line 70 and tests it on line 71 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 52 of contracts/PresaleEth.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. The signer's account holds an EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so depositUSDT and depositCoin, both whenNotPaused (lines 135 and 145), revert. The owner, an account without code that has sent transactions, can unpause it (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
