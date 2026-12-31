---
id: dvn-3f965b50-rotate-signer-before-migrating
format: 2
title: "Tokens on their way to Ethereum lock if this LayerZero verifier's keys take code"
status: confirmed
severity: HIGH
justification: "If its signer takes real code, messages to Ethereum lock until each application's owner switches verifier."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  name: DVN
  project: citrea
  code: bytecode
  code_url: https://etherscan.io/address/0x3f965b507a3ab2dd945c1796c973b206af4e5fcb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Swap each signer key through execute with setSigner before that signer's account takes real code."
evidence_level: source
checks:
- id: ecdsa
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: len
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - evidence-1
  - what
- id: committee
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner adds or removes a signer and runs only when the DVN calls itself
  for:
  - action
  - notes
  - justification
  - what
- id: self
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/DVN.sol
  line: 92
  has: if (address(this) != msg.sender) {
  says: 'onlySelf: the caller must be the DVN itself'
  for:
  - action
  - notes
  - what
- id: exec
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute, the only way the DVN calls itself, checks the quorum signatures on each instruction
  for:
  - action
  - notes
  - justification
  - what
- id: qca
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/DVN.sol
  line: 137
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the signer quorum can appoint an admin without any existing admin
  for:
  - action
- id: q
  call: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  fn: quorum()(uint64)
  is: '1'
  says: quorum is 1
  for:
  - evidence-1
  - justification
  - what
- id: n
  call: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  fn: signerSize()(uint64)
  is: '1'
  says: the set has 1 signers
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: s1
  code: '0xf1ee1f41496e6c7ed3c5065cfd21616f24e770c1'
  is: empty
  says: signer 0xf1ee1f41496e6c7ed3c5065cfd21616f24e770c1 has no code today
  for:
  - justification
- id: set
  call: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  fn: getSigners()(address[])
  is:
  - '0xf1ee1f41496e6c7ed3c5065cfd21616f24e770c1'
  says: the stored signer set
  for:
  - justification
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0386225466d49a06df836a839c42765f79e6575a/dvn-readers/README.md"
  says: "the search for the applications that name this verifier, and what it found"
  for: [notes, justification]
- id: reader-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0386225466d49a06df836a839c42765f79e6575a/dvn-readers/applications.tsv"
  says: "each application, with its owner and delegate"
  for: [notes]
- id: app-config
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: "getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))"
  args: ["0x6925ccd29e3993c82a574ced4372d8737c6dbba6", 30403]
  is: [15, 3, 3, 2, ["0x3f965b507a3ab2dd945c1796c973b206af4e5fcb", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"], ["0x06559ee34d85a88317bf0bfe307444116c631b67", "0x380275805876ff19055ea900cdb2b46a94ecf20d", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"]]
  at: 26726400
  says: "application 0x6925…bba6 requires this verifier for messages from chain 30403"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006925ccd29e3993c82a574ced4372d8737c6dbba6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076c30000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xc85c827133913dda49f642ec9100f5b6b2cd2bb3"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006925ccd29e3993c82a574ced4372d8737c6dbba6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076c30000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-threshold
  call: "0xc85c827133913dda49f642ec9100f5b6b2cd2bb3"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0xc85c827133913dda49f642ec9100f5b6b2cd2bb3"
  fn: "getOwners()(address[])"
  is: ["0xa05b55f1c49ab1a2b600f569ab06e0135220bb5c", "0x578ae0ecc5c4d524b9c71bb734d66301faa073be", "0x66c751439d25e9810c1357d455138660bc5d78e8", "0xbf9871da7ecb19b81837f93065c72dcb31b04312", "0xfe83087e3d021119301c7f17a8d16a815f147ff2"]
  at: 26726400
  says: "the owners of that multisig"
  for: [justification, evidence-3, notes]
- id: all-required
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: "ReceiveUlnBase.sol"
  lines: [97, 101]
  has: "if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {"
  says: "a message counts as verified only when every required verifier has attested"
  for: [what, justification, evidence-2, notes]
- id: declared-name
  source: '0x3f965b507a3ab2dd945c1796c973b206af4e5fcb'
  file: contracts/uln/dvn/DVN.sol
  line: 22
  has: contract DVN is
  says: the source Etherscan matches to this bytecode declares DVN
  for:
  - name
  - notes
- id: operator
  ref: "https://github.com/chainwayxyz/token-bridge/blob/79ba2f13ed0608cecd86232e2cee5992976976c1/config/mainnet/config.toml#L110"
  says: "the bridge repository of Citrea's developers names this verifier as Citrea's"
  for: [project]
- id: not-a-proxy
  storage: "0x3f965b507a3ab2dd945c1796c973b206af4e5fcb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x3f965b507a3ab2dd945c1796c973b206af4e5fcb"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x3f965b507a3ab2dd945c1796c973b206af4e5fcb"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0x3f965b507a3ab2dd945c1796c973b206af4e5fcb"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x3f965b507a3ab2dd945c1796c973b206af4e5fcb"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: actor-live
  call: "0xc85c827133913dda49f642ec9100f5b6b2cd2bb3"
  fn: "nonce()(uint256)"
  is: 13
  says: "that multisig has carried out 13 transactions"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f965b50, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LayerZero DVN signers must be replaced before their accounts move to real code. This LayerZero
    DVN verifies messages only with ECDSA signatures from one of its one stored signer. If its only signer moves
    to real code, it stops verifying and can no longer change its signers, which needs the same signatures. An EIP-7702
    delegation keeps working. Replace a signer through a signed setSigner instruction in execute before that signer''s
    account moves to INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quorum is 1 of 1 signer. The USDT application requires this verifier, and its delegate is a 3 of 5 multisig that can name another verifier."
  claims: "73e430aee0a005e6dcee7323e49b4bca8b8f5df451bb6a0ca267144bcbde4dc1"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from its one signer. If that signer takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x3f965b507a3ab2dd945c1796c973b206af4e5fcb#code) recovers each signature with ECDSA and requires one address from the stored set.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [USDT](https://etherscan.io/address/0x6925ccd29e3993c82a574ced4372d8737c6dbba6) is one application that requires it; its delegate, a [3-of-5 multisig](https://etherscan.io/address/0xc85c827133913dda49f642ec9100f5b6b2cd2bb3), can name another verifier.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (line 93) requires quorum*65 bytes (line 94), recovers each signature with ECDSA.tryRecover (line 104, ecrecover) and requires ascending addresses in the signer set (line 108). At the block quorum is 1 of 1 signers, all accounts without code. DVN.execute (line 176, ADMIN_ROLE) checks these signatures on each instruction before calling its target; setSigner and setQuorum are onlySelf (line 92), so they run only through execute with quorum signatures. quorumChangeAdmin (line 137) lets the quorum appoint an admin without one. Once 1 signer(s) have real code, no quorum can sign: verification and every signer change stop, and the contract is not upgradeable. The DVN holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 3 applications need this verifier on an open route. 3 have an owner or delegate, not zero, who can name another. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a 3-of-5 Safe (0xc85c8271). A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999. Etherscan shows the source only as a Similar Match, so `code` is bytecode.
- Ruled out: an ERC-1271 path for signers with code: verifySignatures only calls tryRecover.
- Ruled out: an upgrade path: the DVN is not a proxy.
- Ruled out: a signer change without signatures: setSigner is onlySelf and only execute or quorumChangeAdmin, both checking quorum signatures, reach it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code.
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
