---
id: rektwtf-f24cc30a-fixed-signer
format: 2
title: NFT mints stop for users once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the signer has no real code. The contract cannot take another signer, and its mint cannot
  make one vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  name: RektWTF
  code: verified
  code_url: https://etherscan.io/address/0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e4b068fb9a0664617753e697f7d15bee25a5daa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the signer''s account free of real code: this contract cannot take another signer.'
evidence_level: source
checks:
- id: src-decl
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/SignatureHelper.sol
  line: 5
  has: address public signer;
  says: the signer is a public address variable
  for:
  - justification
  - what
- id: src-ctor
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/SignatureHelper.sol
  line: 8
  has: signer = _signer;
  says: the constructor stores the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-verify
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  line: 60
  has: verify(messageHash, signature),
  says: mint requires the voucher to verify
  for:
  - what
- id: src-mint
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  lines:
  - 55
  - 67
  has: function mint(bytes calldata signature) external payable whenNotPaused {
  says: mint is external and takes only the voucher from its caller
  for:
  - what
- id: src-nonce
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  line: 58
  has: bytes32 messageHash = _getMessageHash(msg.sender, nonces[msg.sender]++);
  says: the signed message is the caller's address and its nonce
  for:
  - what
- id: src-mint-caller
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  line: 64
  has: _mint(_msgSender(), 1);
  says: one NFT is minted to the caller
  for:
  - justification
  - what
- id: src-no-signer-call
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  lines:
  - 55
  - 67
  has: _mint(_msgSender(), 1);
  says: 'the mint body calls nothing on the signer: its only external effect is the mint to the caller'
  for:
  - justification
  - what
- id: src-owner
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  line: 70
  has: baseURI = newURI;
  says: updateURI writes only the base URI
  for:
  - what
- id: src-withdraw
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  line: 83
  has: '(bool success, ) = recipient.call{value: address(this).balance}("");'
  says: withdraw sends the balance and writes no key
  for:
  - what
- id: src-ecrecover
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/SignatureHelper.sol
  line: 41
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas amount of its own
  for:
  - what
- id: src-compare
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/SignatureHelper.sol
  line: 18
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: a voucher passes only when its recovered address equals the signer
  for:
  - evidence-1
  - what
- id: src-require
  source: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  file: contracts/RektWTF.sol
  line: 61
  has: '"Invalid signature, please contact our support team"'
  says: mint reverts when the voucher does not verify
  for:
  - what
- id: no-set-1
  selector: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: setSigner(address)
  absent: true
  says: the deployed code has no setSigner(address)
  for:
  - action
  - justification
  - what
- id: no-set-2
  selector: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: setSignerAddress(address)
  absent: true
  says: the deployed code has no setSignerAddress(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-1
  selector: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: upgradeTo(address)
  absent: true
  says: the deployed code has no upgradeTo(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-2
  selector: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the deployed code has no upgradeToAndCall(address,bytes)
  for:
  - action
  - justification
  - what
- id: sel-mint
  selector: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: mint(bytes)
  says: the deployed code exposes mint(bytes)
  for:
  - what
- id: signer
  call: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: signer()(address)
  is: '0xd0713149c17f63b64ab13504e6fac896dde252cc'
  says: the signer at the block is the address in the evidence
  for:
  - evidence-2
- id: signer-code
  code: '0xd0713149c17f63b64ab13504e6fac896dde252cc'
  is: empty
  says: the signer's account has no code at the block, so its vouchers recover today
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xd0713149c17f63b64ab13504e6fac896dde252cc'
  is: 0
  says: the signer's account has sent no transaction at the block
  for:
  - evidence-2
- id: paused
  call: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: supply
  call: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: totalSupply()(uint256)
  is: 4873
  says: 4,873 NFTs had been minted at the block
  for:
  - notes
- id: max-supply
  call: '0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6'
  fn: MAX_SUPPLY()(uint256)
  is: 9997
  says: the supply cap is 9,997
  for:
  - notes
- id: ref-eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151 (amended): real code recovers nothing unless vouched; 7702 delegations still recover'
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f24cc30a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RektWTF (verified, not a proxy): mint(bytes) verifies an ECDSA voucher over the caller and nonce
    against signer set only in the constructor (SignatureHelper.sol lines 5, 8, 18, 41); no setter, no upgrade,
    no ERC-1271. At the block signer has no code and nonce 0, contract unpaused, 4,873 of 9,997 minted, holds no
    ETH or priced tokens. Users send vouchers and cannot make the signer vouch: unfixed third-party, INFORMATIONAL,
    impact liveness. Refuter agreed with non-blocking notes; settled kept unchanged.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: mint(bytes) verifies an ECDSA voucher against a signer set only in the constructor; users send the voucher and cannot make the signer vouch, so unfixed: third-party is right; no setter or upgrade replaces the signer."
  claims: "64f0cab52da3d6bf459130ffc5e46fd4083be844bd3931434a393c5e06999176"
related: []
---

## What happens

Each mint checks a voucher from one fixed signer and mints one NFT to the caller. No function or upgrade can replace that signer. If the signer's account takes real code, its vouchers stop recovering, and mints revert. Users send the vouchers, and the mint never runs the signer's code.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xf24cc30a5f8a98566d9109561dc90fd3d64d74c6#code): the signer is stored in the constructor and compared with the recovered address in the signature helper.
- [The signer's account](https://etherscan.io/address/0xd0713149c17f63b64ab13504e6fac896dde252cc): no code and no transaction sent at the block. An EIP-7702 delegation would still recover.

## Reviewer notes

### Mechanism

mint(bytes) (RektWTF.sol, lines 55-67) takes one voucher from its caller, checks it in line 60 with verify, and mints one NFT to msg.sender (line 64). The signed message is the caller's address and its nonce (line 58). verify (SignatureHelper.sol, lines 11-19) recovers the address with plain ecrecover (line 41: no gas amount, no contract-signature branch) and compares it with signer (line 18). signer is a public variable (SignatureHelper.sol line 5) written only by the constructor (line 8, passed in at RektWTF.sol line 22). The rest of the verified source writes no other signer: pause, unpause, updateURI and withdraw (RektWTF.sol lines 28-34, 69-71, 82-86) touch no key, and the deployed code has no setter or upgrade selector. At the block the signer has no code and nonce 0, so its vouchers recover; the contract is unpaused, with 4,873 of 9,997 minted. If the signer's account takes real code, ecrecover returns nothing for it, the comparison fails and mint reverts (line 61). The mint never calls the signer, and a vouch exists only where the signer's own code has run first in the same transaction; a user's mint does not run it. A warm signer does not help, since a recovery of an account with real code returns nothing unless it vouches. So the users lose, and the signer's holder is the one who would cause it by moving the account to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Gas: the recovery is a plain ecrecover with no gas amount (line 41); a warm signer does not help one with real code.
- Ruled out: Vouch: the mint calls nothing on the signer. What its account would run if it took code is its own choice and not known; a vouch needs that code to run first in the same transaction.
- Ruled out: ERC-1271: none; the check is ECDSA recovery and an equality test (SignatureHelper.sol lines 11-19).
- Ruled out: Setters and upgrades: none in the deployed code; the owner's functions (pause, unpause, updateURI, withdraw) write no signer.
- Ruled out: Path state: unpaused at the block, with supply left (4,873 of 9,997), so the path is open.
- Ruled out: Signer activity: no transaction sent at the block (nonce 0); its vouchers are signed off chain.
- Ruled out: Rechecked later: the voucher is checked in the mint transaction its user sends, not later on a signature another party acted on.
- Ruled out: Breaks by itself: with nobody migrating, the signer has no code, so its vouchers recover as today.
- Ruled out: Copies and dependents: the dossier lists none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
