---
id: upgradedvg-61ffa596-signer-upgrade-only
format: 2
title: DVG to DVD swap stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the swap and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61ffa596abbba47fe6014bda91f894b2dae6de05'
  name: UpgradeDVG
  code: verified
  code_url: https://etherscan.io/address/0x89a46428e749e23c187584ba8e91ce62f0a2c1fb#code
  proxy_of: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x59e83877bd248cbfe392dbb5a8a29959bcb48592'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that can take a new signer before the signer account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: contracts/UpgradeDVG.sol
  line: 105
  has: address recoveredAddress = ECDSA.recover(messageHash, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: contracts/UpgradeDVG.sol
  line: 106
  has: 'return (recoveredAddress == signer) ? true : false;'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 67
  - 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns nothing
  for:
  - what
- id: swap-sig
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: contracts/UpgradeDVG.sol
  line: 57
  has: require(isValidSignature(sender, _allowedAmount, _signature)
  says: upgradeDVG requires the signer's signature of the sender's allowed amount
  for:
  - what
- id: airdrop-sig
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: contracts/UpgradeDVG.sol
  line: 87
  has: require(isValidSignature(user, allowedAmount, signature)
  says: the owner's airdropDVD requires the same signature
  for:
  - what
- id: pay
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: contracts/UpgradeDVG.sol
  lines:
  - 67
  - 68
  has: dvd.safeTransferFrom(vault, sender, dvdAmount);
  says: DVD is paid out of the vault, against the user's DVG
  for:
  - what
  - whose
- id: init
  source: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  file: contracts/UpgradeDVG.sol
  lines:
  - 33
  - 41
  has: signer = _signer;
  says: the signer is written in initialize
  for:
  - action
  - what
- id: no-setter
  selector: '0x89a46428e749e23c187584ba8e91ce62f0a2c1fb'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - what
- id: upgrade
  source: '0x61ffa596abbba47fe6014bda91f894b2dae6de05'
  file: '@openzeppelin/contracts/proxy/TransparentUpgradeableProxy.sol'
  line: 105
  has: function upgradeTo(address newImplementation) external virtual ifAdmin {
  says: the proxy's admin can replace the code
  for:
  - action
  - justification
  - what
- id: admin-slot
  storage: '0x61ffa596abbba47fe6014bda91f894b2dae6de05'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000059e83877bd248cbfe392dbb5a8a29959bcb48592'
  says: the proxy admin is 0x59e8...8592
  for:
  - action
  - justification
- id: safe-threshold
  call: '0x59e83877bd248cbfe392dbb5a8a29959bcb48592'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe that two owners can act through
  for:
  - action
  - justification
- id: signer
  call: '0x61ffa596abbba47fe6014bda91f894b2dae6de05'
  fn: signer()(address)
  is: '0x66df02347beafade5d94745f00ec953b53fdb3a3'
  says: the signer is 0x66df...b3a3
  for:
  - evidence-2
  - what
  - whose
- id: signer-code
  code: '0x66df02347beafade5d94745f00ec953b53fdb3a3'
  is: empty
  says: the signer is a plain account
  for:
  - evidence-2
- id: vault
  call: '0x61ffa596abbba47fe6014bda91f894b2dae6de05'
  fn: vault()(address)
  is: '0x66df02347beafade5d94745f00ec953b53fdb3a3'
  says: the vault is the same address as the signer
  for:
  - evidence-2
  - whose
- id: vault-dvd
  call: '0x77dce26c03a9b833fc2d7c31c22da4f42e9d9582'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66df02347beafade5d94745f00ec953b53fdb3a3'
  is: 210820922580996886722516
  says: the vault holds about 210,821 DVD
  for:
  - evidence-2
- id: allowance
  call: '0x77dce26c03a9b833fc2d7c31c22da4f42e9d9582'
  fn: allowance(address,address)(uint256)
  args:
  - '0x66df02347beafade5d94745f00ec953b53fdb3a3'
  - '0x61ffa596abbba47fe6014bda91f894b2dae6de05'
  is: 9999994210819922580996886722516
  says: the vault lets the proxy spend its DVD
  for:
  - evidence-2
- id: "who-sends"
  source: "0x89a46428e749e23c187584ba8e91ce62f0a2c1fb"
  file: "contracts/UpgradeDVG.sol"
  line: 54
  has: "address sender = _msgSender();"
  says: "upgradeDVG acts for its sender: holders send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-61ffa596, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: UpgradeDVG checks swaps and airdrops against one stored signer set
    only in initialize; the admin 2-of-3 Safe can upgrade to a new signer. Author and refuter agree; verify_card
    accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (UpgradeDVG.sol:100-107) compares ECDSA.recover with signer, set only in initialize (line 40), no setter; upgradeDVG and airdropDVD both need it; admin Safe 2-of-3 can upgrade"
  claims: "0324f8db44f94d0b77afac24d0c293ed6461a7bd6322269ff587b65d55b3449a"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Swap needs the stored signer, replaced only by the Safe's upgrade; the DVD behind it is the signer-vault's own (operator), not users'; holders keep their DVG if refused"
  claims: "632ae99bd66451b3c83f22a382b23cc1a98394135c846527974a98aa60463c42"
related: []
---

## What happens

This contract swaps DVG for DVD from a vault when a stored signer has signed the user's allowed amount. The signer is set once at initialization and only a code upgrade replaces it. If the signer account takes real code, every swap and airdrop fails. Holders cannot make it vouch.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x89a46428e749e23c187584ba8e91ce62f0a2c1fb#code) recovers the signature with ECDSA and accepts it only if it equals the stored signer.
- The [signer](https://etherscan.io/address/0x61ffa596abbba47fe6014bda91f894b2dae6de05#readProxyContract) is a plain account, also the vault, which holds about 210,821 DVD for swaps.

## Reviewer notes

### Mechanism

upgradeDVG (UpgradeDVG.sol lines 53-70) and the owner-only airdropDVD (lines 78-98) both require isValidSignature (lines 100-107): it hashes the user and the allowed amount, recovers with OpenZeppelin ECDSA.recover (which reverts when ecrecover returns zero, ECDSA.sol line 68) and compares with the stored signer. The signer is written only in initialize (line 40); the implementation has no setter, so only the proxy admin (EIP-1967 admin slot: Safe 0x59e8...8592, version 1.1.1, 2 of 3 owners) can replace it with upgradeTo. DVD is paid by transferFrom out of the vault, which is the same address as the signer: 210,820.92 DVD and an allowance to the proxy of about 9.99e30 at the block, so the path is open. Under EIP-8151 an ecrecover that yields an account with real code returns nothing, recover reverts, and both functions fail. Amended text: holders need the key's signature and lose the swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path: isValidSignature has only the ECDSA comparison (lines 100-107), and the owner's airdropDVD needs the same signature (line 87).
- Ruled out: the key state: the signer is a plain account with no code (nonce 7) at the block, so it signs today.
- Ruled out: a rechecked voucher: a user holding a signed allowance has given nothing for it, and the signer is also the vault, which can stop payouts by lowering its DVD allowance without migrating; this is a notice.
- Ruled out: breaking by itself: ECDSA.recover calls the precompile with all remaining gas (no fixed amount), so nothing fails with nobody migrating.
- Ruled out: other copies: none listed; the implementation 0x89a46428 is a separate row, and this card covers the proxy alone, with its own signer and vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
