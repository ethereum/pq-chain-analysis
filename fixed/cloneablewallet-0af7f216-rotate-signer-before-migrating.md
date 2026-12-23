---
id: cloneablewallet-0af7f216-rotate-signer-before-migrating
format: 2
title: Wallet keys stop signing once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key's account takes real code; it rotates first, or still acts by sending if its
  cosigner signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0af7f2162b4714c99f49b8c4fb4f3cece026b432'
  name: CloneableWallet
  code: verified
  code_url: https://etherscan.io/address/0xed69ac1cab88cc82ff417131bdc69d93427107b4#code
  proxy_of: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  copies: 7202
  family: ca85fe9aaadf0b3fbf8a7518ba398149
  upgradeable: 'no'
value:
  usd: 533
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a key or cosigner via setAuthorized through the wallet, or emergencyRecovery, before its account
  takes real code.
evidence_level: source
checks:
- id: inv2
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  lines:
  - 835
  - 836
  has: address signer = ecrecover(operationHash, v[0], r[0], s[0]);
  says: invoke2 recovers the signer and the cosigner from two ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: inv2auth
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  line: 853
  has: require(requiredCosigner == signer || requiredCosigner == cosigner, "Invalid authorization.");
  says: invoke2 runs only when the recovered pair matches the stored authorization
  for:
  - evidence-1
  - what
- id: sendsigner
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  lines:
  - 792
  - 802
  has: require(requiredCosigner == cosigner || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1SignerSends takes the key from the caller and recovers only the cosigner
  for:
  - evidence-1
  - justification
  - what
- id: sendcosigner
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  lines:
  - 742
  - 758
  has: require(requiredCosigner == signer || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1CosignerSends recovers only the key and takes the cosigner from the caller
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  lines:
  - 646
  - 668
  has: if (address(authorizations[authVersion + uint256(signer)]) != cosigner) {
  says: isValidSignature approves a message only from recovered signatures matching a stored pair
  for:
  - what
- id: setauth
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  lines:
  - 516
  - 530
  has: authorizations[authVersion + uint256(_authorizedAddress)] = _cosigner;
  says: setAuthorized adds, changes or removes an authorized key and its cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invoked
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  line: 373
  has: require(msg.sender == address(this), "must be called from `invoke()`");
  says: setAuthorized can only be called by the wallet itself, through an invoke function
  for:
  - action
  - evidence-2
  - what
- id: recovery
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  lines:
  - 541
  - 551
  has: authVersion += AUTH_VERSION_INCREMENTOR;
  says: emergencyRecovery clears all keys and installs a new key pair
  for:
  - action
  - evidence-2
  - what
- id: onlyrec
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  line: 350
  has: require(msg.sender == recoveryAddress, "sender must be recovery address");
  says: the recovery address acts by sending the call itself, with no signature
  for:
  - action
  - evidence-2
  - what
- id: inv0
  source: '0xed69ac1cab88cc82ff417131bdc69d93427107b4'
  file: CloneableWallet.sol
  line: 713
  has: require(address(authorizations[authVersion + uint256(msg.sender)]) == msg.sender, "Invalid authorization.");
  says: invoke0 lets a key with no cosigner act alone by sending
  for:
  - what
- id: init
  call: '0x0af7f2162b4714c99f49b8c4fb4f3cece026b432'
  fn: initialized()(bool)
  is: true
  says: this wallet was initialized with its own keys
  for:
  - notes
- id: version
  call: '0x0af7f2162b4714c99f49b8c4fb4f3cece026b432'
  fn: authVersion()(uint256)
  is: '1461501637330902918203684832716283019655932542976'
  says: 'authVersion is still 1 << 160: no emergency recovery has run'
  for:
  - notes
- id: recaddr
  call: '0x0af7f2162b4714c99f49b8c4fb4f3cece026b432'
  fn: recoveryAddress()(address)
  is: '0x9907A7389D7638b2ebf708a8Dc1D330737421fac'
  says: the recovery address set on this wallet
  for:
  - action
  - evidence-2
- id: reccode
  code: '0x9907a7389d7638b2ebf708a8dc1d330737421fac'
  is: empty
  says: 'the recovery address has no code: it is a plain key'
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0af7f216, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A CloneableWallet clone (verified code, its own state): funds move when its authorized key and
    cosigner approve, each by an ECDSA signature or by sending the call; message approvals are ECDSA only. A key
    or cosigner whose account takes real code stops signing: a migration notice (PQ-17), re-rated from the old LOW
    to INFORMATIONAL, kept a candidate on its two open questions (who holds the key pair, and when the wallet was
    last used). The pair (0xc34966af, 0x277afdee) has no code at the block; setAuthorized through the wallet, or
    emergencyRecovery by the recovery address (no code, never sent a transaction, presumed live), replaces a key.
    This address only. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: invoke2/invoke1*/isValidSignature (CloneableWallet.sol 646-668, 742-853) check stored pairs by ECDSA; setAuthorized and emergencyRecovery rotate them; recovery key nonce 0"
  claims: "52b795873583efb6c81621284df861f023d37477136e98de7e83d8a6cb43dd77"
related: []
---

## What happens

The wallet moves funds when a key and its cosigner approve, each by an ECDSA signature or by sending the call itself. A key with real code stops signing, including message approvals; it is replaced through the wallet or by the recovery address.

## Evidence

- The [verified source](https://etherscan.io/address/0xed69ac1cab88cc82ff417131bdc69d93427107b4#code) checks the key and its cosigner by ECDSA against stored pairs; either one can send the call itself instead.
- Keys are replaced through the wallet itself, or by its [recovery address](https://etherscan.io/address/0x9907a7389d7638b2ebf708a8dc1d330737421fac), a plain key, which can reset them all.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of CloneableWallet 1.1.0, initialized with its own state. Authorizations map an authorized key to its cosigner. invoke2 recovers both from ECDSA signatures (lines 835-853); invoke1CosignerSends recovers the key and takes the cosigner from msg.sender (742-758); invoke1SignerSends takes the key from msg.sender and recovers the cosigner (792-802); invoke0 needs a key with no cosigner as msg.sender (713). isValidSignature recovers one or two signatures and checks the stored pair (646-668), with no msg.sender alternative. Under EIP-8151 a key or cosigner whose account has real code no longer recovers; an EIP-7702 delegation still recovers. setAuthorized (onlyInvoked, 516-530) replaces a pair; emergencyRecovery (onlyRecoveryAddress, 541-551) bumps authVersion and installs a new pair. The recovery address at the block has no code and nonce 0 (never sent; presumed live).

### Checks

- Header facts: this address alone, at block 26,438,999; 7,202 addresses run this code.
- Ruled out: erc1271: the wallet never asks its keys through ERC-1271; keys are checked only by ecrecover or as msg.sender.
- Ruled out: direct-path: a migrated key can still act by sending the invoke call itself while the other half of its pair signs by ECDSA (or via invoke0 with no cosigner); message approvals have no such path.
- Ruled out: unused-implementation: this address is a clone with its own state: initialized() true, its own recovery address.
- Ruled out: breaks-by-itself: Solidity ecrecover forwards all gas; the scan shows no constant gas and no replays for the family.
- Ruled out: rechecked-later: no signature is stored and checked again later.

### Questions

- Who holds this wallet's authorized key and cosigner (the wallet service or the user)? Only events show them; whose stays unset.
- The dossier shows no call to this wallet in the 90 days to the block; when was it last used? Only logs or the key's nonce show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
