---
id: gptapes-eaa9759c-fixed-signer
format: 2
title: GPT-Apes presale stops if its fixed signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  name: GPTApes
  code: verified
  code_url: https://etherscan.io/address/0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd64c7db7aaf6e2e2651367aec4dde582aa2d5e1f'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the presale signer's account free of real code; a new signer needs a new deployment.
evidence_level: source
checks:
- id: recover
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: GPTApe.sol
  line: 63
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presalereq
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: GPTApe.sol
  line: 99
  has: require(verifyAddressSigner(signature), "Address is not allowlisted");
  says: preSaleMint requires the signer's signature
  for:
  - evidence-1
  - evidence-2
  - what
- id: signerdecl
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: GPTApe.sol
  line: 40
  has: address private signerAddress = 0xF84f0303565De612108aC24593DeffBF124A93ef;
  says: the signer is set at deployment in its declaration; the source has no setter for it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  slot: 9
  is: '0x000000000000000000000000f84f0303565de612108ac24593deffbf124a93ef'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xf84f0303565de612108ac24593deffbf124a93ef'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xf84f0303565de612108ac24593deffbf124a93ef'
  is: 0
  says: the signer has a nonce of 0
  for:
  - notes
- id: ecdsalib
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v4.7.3) (utils/cryptography/ECDSA.sol)
  says: the library is OpenZeppelin ECDSA 4.7.3
  for:
  - notes
- id: ecrecover
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: ECDSA.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile, with no ERC-1271 path
  for:
  - what
- id: presaleopen
  call: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  fn: pausedPresale()(bool)
  is: false
  says: the presale is not paused
  for:
  - what
- id: saleopen
  call: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  fn: pausedSale()(bool)
  is: false
  says: the public sale is not paused
  for:
  - what
- id: supply
  call: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  fn: totalSupply()(uint256)
  is: 363
  says: 363 tokens minted, below the 10,000 cap
  for:
  - notes
- id: mintpub
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: GPTApe.sol
  lines:
  - 69
  - 70
  has: function Mint(uint64 quantity) external payable { require(!pausedSale, "Sale Paused");
  says: the public Mint needs no signature, only an unpaused sale
  for:
  - what
- id: withdraw
  source: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  file: GPTApe.sol
  lines:
  - 106
  - 107
  has: 'function withdrawTo(address receiver) public onlyOwner { (bool withdrawalSuccess, ) = payable(receiver).call{value:
    address(this).balance}("");'
  says: the ETH held is mint proceeds the owner withdraws
  for:
  - whose
- id: owner
  call: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  fn: owner()(address)
  is: '0xd64c7db7aaf6e2e2651367aec4dde582aa2d5e1f'
  says: the owner at the block
  for:
  - whose
- id: ownernonce
  nonce: '0xd64c7db7aaf6e2e2651367aec4dde582aa2d5e1f'
  is: 20
  says: the owner has a nonce of 20
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  is: 17500000000000000
  says: the contract holds 0.0175 ETH
  for:
  - whose
- id: tx
  tx: '0x656293366fa5ee087e59e0f5526d38824fe65d5e084f69807b74e290c95c45b1'
  to: '0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53'
  ok: true
  says: a successful preSaleMint call (selector 0xe3cd521e) to this address
  for:
  - evidence-2
- id: "who-sends"
  source: "0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53"
  file: "GPTApe.sol"
  line: 89
  has: "require((_numberMinted(msg.sender) - _getAux(msg.sender)) + quantity <= preSaleMaxMint, \"Presale limit exceeded\");"
  says: "preSaleMint acts for its sender: the user sends it with the signature"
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
- who: r-eaa9759c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GPT-Apes presale: signer fixed at deployment, OZ 4.7.3 ECDSA; moved to fixed-signer, PQ-17 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. GPT-Apes presale: signer fixed at deployment, OZ 4.7.3 ECDSA; moved to fixed-signer, PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "a68253dc8cbbcca33bd8e818a1e24e37ac91391494f7450cd5ee3b53eb6bc0eb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0054fa96ff67400a3d042cc6df54b7b1d9024b1af570fecfb9a1a186e6df7e4b"
related: []
---

## What happens

The open presale mints only with an ECDSA signature over the buyer's address by one signer key, set at deployment. If that account takes real code, every presale mint fails. Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working. The public mint is also open.

## Evidence

- [preSaleMint](https://etherscan.io/address/0xeaa9759cf6a538b4bcc4d4ae1df12fbb61382b53#code) requires the recovered address to equal a signer address that no function in the code changes.
- [A presale mint](https://etherscan.io/tx/0x656293366fa5ee087e59e0f5526d38824fe65d5e084f69807b74e290c95c45b1) by signature, in block 16,678,646.

## Reviewer notes

### Mechanism

preSaleMint (GPTApe.sol lines 86-102) checks pausedPresale, the supply cap, the presale per-wallet limit and the price, then requires verifyAddressSigner (line 99). verifyAddressSigner (lines 60-64) hashes msg.sender, applies the eth-signed-message prefix and compares OpenZeppelin 4.7.3 ECDSA.recover with signerAddress (line 63). signerAddress is set in its declaration (line 40), stored in slot 9, and the verified source names it nowhere else: no setter, no upgrade (not a proxy). The library is ECDSA only; there is no ERC-1271 or SignatureChecker path, so a signer whose account takes real code recovers nothing under EIP-8151. At block 26,438,999 pausedPresale and pausedSale are both false, 363 of 10,000 tokens are minted, and the signer 0xf84f...93ef has no code and a nonce of 0 (presumed live). The owner 0xd64c...5e1f (no code, a nonce of 20) can pause either sale and withdraw the contract's ETH with withdrawTo. Amended text: presale buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check: the contract uses OpenZeppelin ECDSA 4.7.3 recover only (GPTApe.sol line 63, ECDSA.sol line 157); SignatureChecker is not in the source.
- Ruled out: a replaceable key (the old row's rotate root issue): signerAddress appears only at lines 40 and 63 of the verified source; the owner's functions set prices, rounds, sale states and the base URI, not the signer.
- Ruled out: a closed path: pausedPresale is false and the supply cap is not reached at the block, so the presale is open; the owner can pause or reopen it.
- Ruled out: a signed shortcut beside a direct call (PQ-19 step 3): the signer only authorises others' presale mints and has no direct call doing the same; buyers keep the public Mint, a different sale (price, free allowance, limit), which the owner can pause.
- Ruled out: a rated effect: no fixed gas amount (ECDSA.recover calls ecrecover with all gas) and no signature another party holds and acted on that is checked later; the signature is used in the same call.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
