---
id: matr1x2061-9a27d13a-rotate-signer-before-migrating
format: 2
title: 'Matr1x2061: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed minting is closed and sold out; a live upgrader can change the limits before reopening it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a27d13a4896baa03843a0728dff6007d665f8ee'
  name: Matr1x2061
  code: verified
  code_url: https://etherscan.io/address/0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c#code
  proxy_of: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  copies: 2
  family: 148f39f31971054d33534532d38cfe1c
  upgradeable: 'yes'
  admin: '0x7418e7b5b8292e96acb849f9ae9e14441aeb9d4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 67
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  file: Matr1x2061.sol
  line: 3702
  has: address signerOwner = signatureWallet(_msgSender(),1,_salt,"matr1xlist",_signature);
  says: mlMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  file: Matr1x2061.sol
  line: 3705
  has: require(signerOwner == verifySigner, "Not authorized to mint");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  file: Matr1x2061.sol
  line: 3797
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9a27d13a4896baa03843a0728dff6007d665f8ee'
  fn: verifySigner()(address)
  is: '0xdff1113d60988df55cf6b181ade251a4496d3495'
  says: The signer it keeps in storage is 0xdff1113d60988df55cf6b181ade251a4496d3495 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xdff1113d60988df55cf6b181ade251a4496d3495'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: closed-state
  call: '0x9a27d13a4896baa03843a0728dff6007d665f8ee'
  fn: saleState()(uint8)
  is: 4
  says: Neither signed mint phase is active.
  for: [what, justification, notes]
- id: sold-out
  call: '0x9a27d13a4896baa03843a0728dff6007d665f8ee'
  fn: totalSupply()(uint256)
  is: 2061
  says: Supply exceeds both signed mint allocations.
  for: [what, justification, notes]
- id: signed-mint-guards
  source: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  file: Matr1x2061.sol
  lines: [3689, 3734]
  has: require(total + 1 <= (MATR1XLIST_NUM+LUCKYLIST_NUM), "LuckyList sold out");
  says: Both signed mint paths enforce phases and fixed allocation limits.
  for: [what, justification, notes]
- id: upgrade-authority
  source: '0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c'
  file: Matr1x2061.sol
  line: 3636
  has: function _authorizeUpgrade(address newImplementation) internal onlyRole(UPGRADER_ROLE) override {}
  says: An upgrader can replace the logic, including mint guards.
  for: [what, justification, notes]
- id: live-upgrader
  call: '0x9a27d13a4896baa03843a0728dff6007d665f8ee'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3', '0x7418e7b5b8292e96acb849f9ae9e14441aeb9d4c']
  is: true
  says: The account retains the upgrade role.
  for: [what, justification, notes]
- id: upgrader-code
  code: '0x7418e7b5b8292e96acb849f9ae9e14441aeb9d4c'
  is: empty
  says: The upgrader has no code preventing it from acting.
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms stored-signer ECDSA minting and setSigner; pinned checks show closed, exhausted phases and a live upgrader able to reopen them, supporting the conditional migration notice."
  claims: "88287817ce84536f6babf326ddb02e9e8096a144f7e2b331a40b09aabed5c2cb"
related: []
---

## What happens

Matr1x2061's signed minting is closed and sold out. A live upgrader can change its limits and reopen it. If reopened after its signing account takes real code, signatures fail; an EIP-7702 delegation keeps working. setSigner replaces the signer.

## Evidence

- [mlMint](https://etherscan.io/address/0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xee8e0e67d48238048cbe5ffa8559d0b0799cf68c#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xdff1…3495](https://etherscan.io/address/0xdff1113d60988df55cf6b181ade251a4496d3495), an account without code.

## Reviewer notes

### Mechanism

mlMint (Matr1x2061.sol, line 3689) recovers a signer on line 3702 and tests it on line 3705 against the signer it keeps in storage (verifySigner() returns 0xdff1113d60988df55cf6b181ade251a4496d3495). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Matr1x2061.sol, line 3797) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- saleState4 closes mlMint and llMint. Supply2061 exceeds their fixed thresholds1000 and1801. Both use the lifetime counter, which only increments; merely changing saleState cannot reopen them.
- The proxy's live UPGRADER_ROLE holder can replace the implementation to change the exhausted guards. Its address has no code. Reopening therefore requires an upgrade, not just setStatus. No other public signed state-changing path bypasses these mint limits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds both signed mint phases closed and sold out, with a live upgrade path.
