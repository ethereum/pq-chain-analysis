---
id: yetimigrator-365ad5d6-rotate-signer-before-migrating
format: 2
title: Yeti migrator's signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Withdrawals stop only if the signer moves to real code unprepared; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  name: YetiMigrator
  code: verified
  code_url: https://etherscan.io/address/0x3258e41cdd5d7b2cc34562f18e17564e30bf109d#code
  proxy_of: '0x3258e41cdd5d7b2cc34562f18e17564e30bf109d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd7c55b0e004452784fd927da06b5d81016c189ec'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setDesignatedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x3258e41cdd5d7b2cc34562f18e17564e30bf109d'
  file: contracts/YetiMigrator.sol
  line: 47
  has: require (getSigner(token) == designatedSigner, "Not designated Signer");
  says: WithdrawToken accepts only a signature recovered to designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3258e41cdd5d7b2cc34562f18e17564e30bf109d'
  file: contracts/YetiSigner.sol
  line: 45
  has: return ECDSAUpgradeable.recover(digest, rarity.signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: lock
  source: '0x3258e41cdd5d7b2cc34562f18e17564e30bf109d'
  file: contracts/YetiMigrator.sol
  lines:
  - 35
  - 38
  has: yeti.safeTransferFrom(_msgSender(), address(this), tokenIds[i]);
  says: StartGame pulls the caller's Yetis into the contract
  for:
  - what
- id: setter
  source: '0x3258e41cdd5d7b2cc34562f18e17564e30bf109d'
  file: contracts/YetiMigrator.sol
  lines:
  - 28
  - 29
  has: designatedSigner = _signer;
  says: setDesignatedSigner replaces the signer, owner only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: psigner
  call: '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  fn: designatedSigner()(address)
  is: '0x79BF6Ab2d78D81da7d7E91990a25A81e93724a60'
  says: a designated signer is set
  for:
  - what
- id: signerlive
  code: '0x79bf6ab2d78d81da7d7e91990a25a81e93724a60'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: owner
  call: '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  fn: owner()(address)
  is: '0x99834733C91aAE2f5BB0725105c9E843Cb297A27'
  says: the contract's owner
  for:
  - action
  - justification
- id: ownerlive
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 3667
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: setok
  call: '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  data: '0xa83e52b40000000000000000000000001111111111111111111111111111111111111111'
  from: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 0x
  says: setDesignatedSigner succeeds from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  data: '0xa83e52b40000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: setDesignatedSigner reverts from anyone else
  for:
  - action
- id: yeti
  storage: '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  slot: '0x9b'
  is: '0x00000000000000000000000065c5493e6d4d7bf2da414571eb87ed547eb0abed'
  says: the token the contract escrows (slot 155)
  for:
  - what
- id: yetiname
  call: '0x65c5493e6d4d7bf2da414571eb87ed547eb0abed'
  fn: name()(string)
  is: Yeti Town
  says: that token is Yeti Town
  for:
  - what
- id: yetibal
  call: '0x65c5493e6d4d7bf2da414571eb87ed547eb0abed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  is: '0'
  says: the contract holds no Yeti
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x365ad5d6b327cef7f02d862217852af5868ae27c'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: no1271
  bytecode: '0x3258e41cdd5d7b2cc34562f18e17564e30bf109d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
- id: padmin
  call: '0xd7c55b0e004452784fd927da06b5d81016c189ec'
  fn: owner()(address)
  is: '0x99834733C91aAE2f5BB0725105c9E843Cb297A27'
  says: the same EOA owns the ProxyAdmin
  for:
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
- who: r-365ad5d6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 migration notice, INFORMATIONAL (was LOW); YetiMigrator proxy, designatedSigner set, path
    live, owner can rotate with setDesignatedSigner; holds nothing; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: WithdrawToken requires ECDSA recover == designatedSigner (YetiMigrator.sol:47); onlyOwner setDesignatedSigner (:28) works from the live EOA owner; no 1271, pause, timed or other exit; no duplicate."
  claims: "e56fd7f3e797b490402e5e994d51b0f7f491f6028f1ae314ad0243962c241fb7"
related: []
---

## What happens

Owners lock Yeti Town NFTs here and take them back with WithdrawToken, which needs an ECDSA signature from one designated signer, set at the block. If that signer moves to real code, withdrawals stop until the owner sets another; an EIP-7702 delegation keeps working. It holds no Yeti NFT and no ETH.

## Evidence

- [WithdrawToken](https://etherscan.io/address/0x3258e41cdd5d7b2cc34562f18e17564e30bf109d#code) requires the recovered signer to equal designatedSigner, which the owner can change.

## Reviewer notes

### Mechanism

The proxy runs YetiMigrator (EIP-1967 slot). StartGame (lines 35-41) pulls a caller's Yeti NFTs into the contract. WithdrawToken (lines 46-54) hashes an EIP-712 Rarity struct, recovers the signer with OpenZeppelin ECDSA (YetiSigner line 45), requires it to equal designatedSigner (line 47), requires pass + 5 minutes >= now, msg.sender == userAddress and an unused (sender, pass) nonce, then sends the NFT back. At the block designatedSigner is 0x79bf...4a60 (an account with no code and nonce 0, presumed live), the token is Yeti Town (0x65c5...abed) and the proxy holds none of it. setDesignatedSigner (line 28) is onlyOwner; the owner 0x9983...7a27 is an EOA with nonce 3,667, and a simulated call from it succeeds, from anyone else it reverts. The same EOA owns the ProxyAdmin, so it can also upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: the implementation's code has no 0x1626ba7e selector and WithdrawToken compares only the ECDSA result.
- Ruled out: A direct path: no other function sends Yetis out; only an upgrade by the ProxyAdmin owner could.
- Ruled out: A closed path: no pause flag or cap exists; the signer is set, the owner is a live EOA, and the token address is set, so the path is live though nothing is locked now.
- Ruled out: A rated issue: the recovery forwards all gas through OpenZeppelin ECDSA (no fixed amount), and the signature is checked once at withdrawal, never rechecked after another party acted on it.
- Ruled out: The implementation 0x3258e41c is a separate row (never initialized there).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
