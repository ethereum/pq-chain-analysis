---
id: testtoken-0e916305-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder still sets allowances with approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e9163052a07a63dfdb831ebe10044bb730569fc'
  name: TestToken
  code: verified
  code_url: https://etherscan.io/address/0xa15c05906aaff11087e7d041c03b0933d9de7251#code
  proxy_of: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  copies: 2
  family: 242afae1adbd38ce709a287dfdd6b461
  upgradeable: 'yes'
  admin: '0xc6e325a5dad7921831f04d0a7e215dae9f6aae73'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts run real code.
evidence_level: source
checks:
- id: impl
  storage: '0x0e9163052a07a63dfdb831ebe10044bb730569fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a15c05906aaff11087e7d041c03b0933d9de7251'
  says: the proxy runs the TestToken code at 0xa15c…7251
  for:
  - evidence-1
  - evidence-2
  - what
- id: initialized
  storage: '0x0e9163052a07a63dfdb831ebe10044bb730569fc'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the token was initialized at the proxy (version 1, not initializing)
  for:
  - what
- id: supply
  call: '0x0e9163052a07a63dfdb831ebe10044bb730569fc'
  fn: totalSupply()(uint256)
  args: []
  is: '1011000000000000000000000'
  says: 1,011,000 tokens exist at the proxy, so holders can grant allowances
  for:
  - what
- id: selector-permit
  selector: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the compiled implementation has permit
  for:
  - what
- id: inherits-permit
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: contracts/dummy/TestToken.sol
  line: 94
  has: ERC20PermitUpgradeable,
  says: TestToken inherits the upgradeable ERC20 permit
  for:
  - what
- id: permit-recover
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: ecrecover
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 150
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call that sets an allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 151
  has: address owner = _msgSender();
  says: approve acts for the calling account
  for:
  - evidence-2
- id: pause-on-update
  source: '0xa15c05906aaff11087e7d041c03b0933d9de7251'
  file: contracts/dummy/TestToken.sol
  line: 626
  has: whenNotPaused
  says: the pause guards transfers in _update, not approvals
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0e916305, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestToken proxy, set up (1,011,000 supply): permit ECDSA-only, approve the direct twin, live;
    pause covers transfers only. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (impl) recovers with ECDSA and must equal the holder, approve direct; proxy initialized, supply read; pause hook covers transfers only"
  claims: "0e9a471986745b6099ec5b57a78ae0896c00a5bf5cc203d59722d3f1aaad780a"
related: []
---

## What happens

This token's permit sets an allowance when an ECDSA signature recovers to the holder's address; at the block it is set up and permit is open. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve from the account still works.

## Evidence

- [permit](https://eth.blockscout.com/address/0xa15c05906aaff11087e7d041c03b0933d9de7251?tab=contract) recovers the signer with ECDSA and requires it to equal the holder, then sets the allowance.
- [approve](https://eth.blockscout.com/address/0xa15c05906aaff11087e7d041c03b0933d9de7251?tab=contract) sets the same allowance for the calling account, with no signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation slot points at the TestToken code. TestToken inherits the upgradeable ERC20Permit and does not override permit. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, uses the holder's nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 148, ecrecover) and reverts unless it equals the holder, then calls _approve. approve (ERC20Upgradeable.sol, lines 150-154) calls the same _approve for msg.sender. _approve has no pause check; whenNotPaused sits on _update (TestToken.sol line 626), so a pause stops transfers, not approvals.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders with code: permit uses ECDSA.recover only and never asks the holder's code (lines 66-67).
- Ruled out: A fixed gas amount: ECDSA.recover calls ecrecover directly (line 148), forwarding all gas.
- Ruled out: A pause or blocklist guard on permit: _approve (ERC20Upgradeable.sol lines 304-317) checks only zero addresses; pause and blocklist act in _update.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
