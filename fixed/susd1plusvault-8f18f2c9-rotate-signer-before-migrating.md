---
id: susd1plusvault-8f18f2c9-rotate-signer-before-migrating
format: 2
title: sUSD1+ vault stops confirming deposits if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the manager can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972'
  name: sUSD1PlusVault
  code: verified
  code_url: https://etherscan.io/address/0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b#code
  proxy_of: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  copies: 2
  family: 13cb4c3a42037940976d6759278416b7
  upgradeable: 'yes'
  admin: '0xc8c80c14b8e57080a801951a436ddf456e477f75'
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Add a new signer key with setSigner, and drop the old one, before moving a signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  line: 199
  has: address signer = ECDSA.recover(hash, signature);
  says: confirmShare recovers the signer of the confirmation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signerset
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  line: 200
  has: require(signers[signer], "Invalid signer");
  says: the recovered address must be in the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  line: 209
  has: _mint(msg.sender, sharesAmount);
  says: after the check, confirmShare mints the shares to the depositor
  for:
  - evidence-1
  - what
  - whose
- id: refund
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  lines:
  - 238
  - 239
  has: require(signers[signer], "Invalid signer");
  says: refundShare recovers with ECDSA and checks the same signer list
  for:
  - what
- id: pending
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  line: 162
  has: pendingShares[from][settlementPeriod] += sharesAmount;
  says: a user's deposit is recorded as pending shares awaiting confirmation
  for:
  - what
  - whose
- id: ecrecover
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the OpenZeppelin ECDSA library calls the ecrecover precompile and has no ERC-1271 path
  for:
  - what
- id: ozver
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v5.1.0)
  says: the ECDSA library is OpenZeppelin 5.1.0
  for:
  - notes
- id: setsigner
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  lines:
  - 117
  - 122
  has: signers[signers_[i]] = isSigners_[i];
  says: setSigner adds or removes signer keys and is onlyManager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlymgr
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/VaultBase.sol
  line: 14
  has: require(msg.sender == cedefiManager, "Only cedefi manager");
  says: onlyManager admits only the stored manager
  for:
  - evidence-2
  - what
- id: upg
  source: '0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b'
  file: contracts/vaults/USD1/sUSD1PlusVault.sol
  line: 104
  has: function _authorizeUpgrade(address newImplementation) internal override onlyManager {}
  says: only the manager can upgrade the vault
  for:
  - admin
- id: mgr
  call: '0x8f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972'
  fn: cedefiManager()(address)
  is: '0xc8c80c14b8e57080a801951a436ddf456e477f75'
  says: the manager at the block
  for:
  - admin
  - evidence-2
- id: viasafe
  call: '0xc8c80c14b8e57080a801951a436ddf456e477f75'
  from: '0x60707dfd714c3ac2f086d284145cd8cc6915262f'
  data: '0x4e8cd2930000000000000000000000008f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c484fe516d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the Safe can have the manager call setSigner on this vault (executeCommand) at the block without a revert
  for:
  - action
  - evidence-2
  - justification
- id: outsider
  call: '0xc8c80c14b8e57080a801951a436ddf456e477f75'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x4e8cd2930000000000000000000000008f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c484fe516d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe2517d3f'
  says: an account without the manager's role is refused (AccessControlUnauthorizedAccount)
  for:
  - evidence-2
- id: safe
  call: '0x60707dfd714c3ac2f086d284145cd8cc6915262f'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 of its owners
  for:
  - evidence-2
- id: safeowners
  call: '0x60707dfd714c3ac2f086d284145cd8cc6915262f'
  fn: getOwners()(address[])
  is:
  - '0x604e486a415c4516c225f26023b425459673e643'
  - '0x21886b5b606ab3c714d9538b45186bb842d7c77b'
  - '0x85583012c0a6b3926841ca9e6802b6a585af4f13'
  says: the Safe has 3 owners
  for:
  - notes
- id: paused
  call: '0x8f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-3
- id: signerkey
  call: '0x8f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972'
  fn: signers(address)(bool)
  args:
  - '0x63221caddd5641c81a7365fe3a0dfab4ff6ae2fd'
  is: true
  says: the signer recovered in this vault's past confirmations is set
  for:
  - evidence-3
- id: signercode
  code: '0x63221caddd5641c81a7365fe3a0dfab4ff6ae2fd'
  is: empty
  says: that signer's account has no code at the block
  for:
  - evidence-3
- id: confirmtx
  tx: '0x079649c1db99f0f67989579ab4b054a98827f0fdd530d2183dab12169182a3ab'
  to: '0x8f18f2c97d2f5ec0e1d5b91c1d2ce245a9151972'
  ok: true
  says: a confirmShare call to this vault succeeded (gas 140,666 of 147,749)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f18f2c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sUSD1PlusVault proxy: confirmShare and refundShare need a stored signer recovered with OpenZeppelin
    ECDSA 5.1.0, no ERC-1271; the manager, driven by a 2-of-3 Safe, can replace it with setSigner. LOW to INFORMATIONAL
    migration notice (PQ-17); not paused, path live. Refuter agrees; verify_card accepted. The second address running
    this code was not read.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: confirmShare and refundShare recover with ECDSA against stored signers (recover, signerset, mint, refund); setSigner is manager-only, reachable by the 2-of-3 Safe (onlymgr, viasafe)"
  claims: "e7092fac68f6b7c537c3b92bcc4c87a233e402691edea7210cbb0d6fcc19551b"
related: []
---

## What happens

This vault mints shares for a deposit only after a signer it stores approves it with an ECDSA signature; refunds work the same way. If that signer's account takes real code, confirmations stop until the manager sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [confirmShare](https://etherscan.io/address/0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b#code) recovers the signer with ECDSA and needs it in the stored signer list before it mints.
- [setSigner](https://etherscan.io/address/0xa8e3a7b2fe9ca11a6e99c9057e0ca62774db792b#code) is for the manager only; a 2-of-3 Safe can call it through the [manager](https://etherscan.io/address/0xc8c80c14b8e57080a801951a436ddf456e477f75).
- At the block the vault is not paused and [its known signer](https://etherscan.io/address/0x63221caddd5641c81a7365fe3a0dfab4ff6ae2fd) is set; that account has no code.

## Reviewer notes

### Mechanism

confirmShare (sUSD1PlusVault.sol 177-213) builds an EIP-712 hash of period, deposit txHash, caller and shares, recovers it with OpenZeppelin ECDSA 5.1.0 (line 199), requires signers[signer] (line 200), then moves pendingShares to confirmed and mints to the caller (line 209). refundShare (217-246) does the same and only clears pendingShares. deposit records pendingShares (line 162) and forwards the tokens to the first portfolio (line 151), so a user's deposit becomes shares only through a signed confirmation. setSigner (117-124) adds or removes signers and is onlyManager (VaultBase line 14). The manager 0xc8c8...7f75 is an ERC-1967 proxy (unverified implementation) whose executeCommand(address,bytes) forwards an allow-listed vault call; a simulated executeCommand(vault, setSigner(...)) from Safe 0x6070...262f (Safe 1.4.1, 2 of 3) succeeds at the block, an outsider is refused, and the same Safe sent this vault's recent setUnitNav calls. _authorizeUpgrade is onlyManager (line 104), so the manager is also the upgrade admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-first path: the vault uses the plain OpenZeppelin ECDSA library 5.1.0 (ECDSA.sol line 2, ecrecover at line 148), not SignatureChecker; a signer with real code is refused.
- Ruled out: a direct call by the signer doing the same act (patterns.md, Choosing between patterns, step 3): no function lets a signer confirm or refund by calling; the manager could grant MINTER_ROLE and mint, but that is the manager's act, not the key holder's, and leaves pendingShares unchanged, so not the signed-shortcut pattern.
- Ruled out: a signature another party relied on (rechecked later): a user deposits before any signature exists and acts on none; a confirmation not yet used can be signed again by a new signer, since the deposit's txHash stays unconfirmed.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas. No replay is listed; the confirmShare transaction 0x079649c1...a3ab used 140,666 of a 147,749 limit, a margin above the 3,100 more one recovery can cost.
- Ruled out: path closed: the vault is not paused and signer 0x6322...e2fd (25 recoveries by this address up to block 24,517,966) is set; it is an account with no code and nonce 0, so the key is live off chain. Other signers can only be listed from logs.
- Ruled out: the second address running this code is not this card's; its state was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
