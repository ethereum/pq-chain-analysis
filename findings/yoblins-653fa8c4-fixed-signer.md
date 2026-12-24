---
id: yoblins-653fa8c4-fixed-signer
format: 2
title: Yoblins allow-list minting stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  name: Yoblins
  code: verified
  code_url: https://etherscan.io/address/0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b#code
  copies: 1
  admin: '0xb263e399781ac16fe32e1713fbfcbe642007f27d'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the allow-list phase closed, or deploy a new contract with another signer, before moving the signer's
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  file: Yoblins.sol
  line: 1689
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: allowgate
  source: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  file: Yoblins.sol
  lines:
  - 1643
  - 1646
  has: require(verifyAddressSigner(messageHash, signature), "f");
  says: allow-list minting runs only in the AllowList phase and with a valid signer signature
  for:
  - evidence-1
  - what
- id: fixed
  source: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  file: Yoblins.sol
  line: 1608
  has: signerAddress = _signerAddress;
  says: the constructor sets the signer; no other line writes it
  for:
  - evidence-1
  - justification
  - what
- id: publicgate
  source: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  file: Yoblins.sol
  line: 1661
  has: require(mintStatus == MintStatus.Public && !paused, "s");
  says: public minting runs in the Public phase
  for:
  - what
- id: changestatus
  source: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  file: Yoblins.sol
  lines:
  - 1633
  - 1636
  has: function changeMintStatus(MintStatus _status) external onlyOwner {
  says: the owner can set any phase except PreMint, AllowList included
  for:
  - action
  - evidence-2
- id: withdraw
  source: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  file: Yoblins.sol
  line: 1696
  has: function withdraw() external onlyOwner() {
  says: only the owner can take out the ETH the contract holds
  for:
  - whose
- id: slot16
  storage: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  slot: '0x10'
  is: '0x000000000000000000000200b263e399781ac16fe32e1713fbfcbe642007f27d'
  says: the signer is 0xb263e399781ac16fe32e1713fbfcbe642007f27d, paused is false and the phase is 2, Public
  for:
  - action
  - evidence-2
  - what
- id: status
  call: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  fn: mintStatus()(uint8)
  is: 2
  says: the sale is in the Public phase
  for:
  - what
- id: owner
  call: '0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b'
  fn: owner()(address)
  is: '0xb263e399781ac16fe32e1713fbfcbe642007f27d'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
- id: signercode
  code: '0xb263e399781ac16fe32e1713fbfcbe642007f27d'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: "who-sends"
  source: "0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b"
  file: "Yoblins.sol"
  line: 1645
  has: "require(hashMessage(msg.sender, address(this)) == messageHash, \"i\");"
  says: "mintAllowList acts for its sender: the user sends it with the signature"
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
- who: r-653fa8c4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To fixed-signer, INFORMATIONAL PQ-17: Yoblins'' allow-list mint needs the signer set only in the
    constructor; the phase is off but the live owner can reopen it. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList requires a signature recovering signerAddress (Yoblins.sol:1643-1646,1689), written only in the constructor (1608); slot 16 and owner() match the card"
  claims: "f6712b41ae13ab37272efdad3325eb981abae15c601f087b428a49265fc48ce8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlisted buyers hold the key's signature and lose the allowlist mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "2ed35b38700f9f9036e259e277b721718e023458e51a45cf38e9a645a6eb6666"
related: []
---

## What happens

Yoblins mints to allow-listed buyers only with an ECDSA signature of a signer set at deployment; no function replaces it. If that account takes real code, allow-list minting stops. Allowlisted buyers cannot make it vouch. At the block that phase is not running: the public sale is open.

## Evidence

- [mintAllowList](https://etherscan.io/address/0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b#code) needs a signature that recovers the stored signer, which only the constructor sets.
- The [signer](https://etherscan.io/address/0x653fa8c40b63f51ec1c5e6aab5302c73e6b1b70b#readContract) is the owner's account, which has no code; the owner can reopen the allow-list phase with changeMintStatus.

## Reviewer notes

### Mechanism

mintAllowList (lines 1638-1658) requires mintStatus == AllowList and not paused, a message hash equal to keccak(sender, this), and verifyAddressSigner, which compares signerAddress with the address recovered by OpenZeppelin ECDSA from the eth-signed hash (line 1689). signerAddress (slot 16, packed with paused and mintStatus) is written only in the constructor (line 1608); no function sets it. At the block slot 16 holds signer 0xb263e399781ac16fe32e1713fbfcbe642007f27d, paused false and mintStatus 2 (Public). The owner, the same address, an account with no code, can call changeMintStatus to set AllowList again (lines 1633-1636). Transferring ownership does not change the signer. Amended text: allowlisted buyers send the key's signature and lose the allowlist mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: signerAddress is assigned only at line 1608 in the constructor; transferOwnership and renounceOwnership change only the owner.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner only compares the recovered address (line 1689).
- Ruled out: a closed path: the sale is in the Public phase, but the live owner can switch it back to AllowList (changeMintStatus), so the signed path can reopen.
- Ruled out: a direct path for the same act: mintPublic mints without a signature, but only while the owner keeps the Public phase open; it is a different sale, not the allow-list mint.
- Ruled out: a separate effect of the owner migrating, unrelated to signatures: withdraw sends ETH to the owner with transfer (2,300 gas, line 1698).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
