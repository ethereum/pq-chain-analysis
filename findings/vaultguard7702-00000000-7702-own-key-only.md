---
id: vaultguard7702-00000000-7702-own-key-only
format: 2
title: Accounts that take VaultGuard7702 as real code can no longer execute
status: confirmed
severity: INFORMATIONAL
justification: An account loses this logic's only execute path only by taking real code; the EIP-7702 delegation
  keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000484fb1df9c6682ac252c103b23707c26'
  name: VaultGuard7702
  code: verified
  code_url: https://etherscan.io/address/0x00000000484fb1df9c6682ac252c103b23707c26#code
  copies: 4
  family: aca13f712be1722b8731a56f79bcd4a2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or give the new account code its own execute path, before taking real code.
evidence_level: source
checks:
- id: code
  code: '0x00000000484fb1df9c6682ac252c103b23707c26'
  is: contract
  bytes: 2959
  says: the address runs 2,959 bytes of its own code, not a proxy
  for:
  - what
- id: recover-bytes
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  line: 320
  has: address signer = ECDSA.recover(hash, signature);
  says: the bytes-signature execute recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: self-bytes
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  line: 322
  has: return signer == address(this);
  says: it passes only when the signer is the account the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-vrs
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  line: 358
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the (v,r,s) execute recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: self-vrs
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  line: 360
  has: return signer == address(this);
  says: it passes only when the signer is the account the code runs at
  for:
  - evidence-1
  - justification
  - what
- id: entry-bytes
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  lines:
  - 173
  - 179
  has: validSignatureBytes(target, data, feeToken, feeAmount, nonce, value, deadline, signature)
  says: the first execute runs the signature check before the nonce and the call
  for:
  - action
  - what
- id: entry-vrs
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  lines:
  - 201
  - 204
  has: validSignatureVRS(target, data, feeToken, feeAmount, nonce, value, deadline, v, r, s)
  says: the second execute runs the same signature check
  for:
  - what
- id: fallback
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/VaultGuard7702.sol
  lines:
  - 149
  - 154
  has: receive() external payable {}
  says: receive accepts value and does nothing; fallback likewise
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  selector: '0x00000000484fb1df9c6682ac252c103b23707c26'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 answer for another contract to ask
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0x00000000484fb1df9c6682ac252c103b23707c26'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - evidence-3
- id: nonce-storage
  source: '0x00000000484fb1df9c6682ac252c103b23707c26'
  file: src/types/NonceStorage.sol
  lines:
  - 10
  - 15
  has: mapping(uint256 => bool) executed;
  says: the only storage is a replay-protection nonce map, not a key
  for:
  - evidence-3
- id: foreign-key
  call: '0x00000000484fb1df9c6682ac252c103b23707c26'
  data: '0x29fde22200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417e55526c53fe91811a78a4e4845ebe465c7a309d17dee9d5fc1578d9cfd928952451d6eb01b43f0006eae949bca883d333386b7b0a071711bf3bddd2790447a71c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: an execute correctly signed by another key is refused at the block
  for:
  - evidence-2
  - what
- id: own-key-runs
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x29fde2220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fa18e2ae43d2c3288893ec8818b7b6a58b91e42ba9a21c9b30b9dcac1a4686776b378bf55c46695a43894aac2240608f49e50a2a70878eb19e1132c850c130ce1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x60806040526004361015610018575b361561001657005b005b5f3560e01c806329fde222146100375763303fdac90361000e576101b2565b6101007ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100e35761006a6100e7565b60243567ffffffffffffffff81116100e35761008a90369060040161012d565b919061009461010a565b9160643560843560a4359060c4359260e4359667ffffffffffffffff88116100e3576100df986100cb6100d399369060040161012d565b989097610240565b6040519182918261019e565b0390f35b5f80fd5b6004359073ffffffffffffffffffffffffffffffffffffffff821682036100e357565b6044359073ffffffffffffffffffffffffffffffffffffffff821682036100e357565b9181601f840112156100e35782359167ffffffffffffffff83116100e357602083818601950101116100e357565b907fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0601f602080948051918291828752018686015e5f8582860101520116010190565b9060206101af92818152019061015b565b90565b6101407ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100e3576101e56100e7565b60243567ffffffffffffffff81116100e35761020590369060040161012d565b909161020f61010a565b9260e43560c43560a43560843560643560ff851685036100e3576100df986100d3986101043597610124359961046d565b99989193959790929496804211610442579161033861033e926103308d896103288c8f8f9a6102fc916103479c8f8f61027a913691610558565b6020815191012094604051978896602088019a8b93909796959273ffffffffffffffffffffffffffffffffffffffff9060e096938261010088019b7febad08bc1953d3a68ce5ce075451340f4ff9988bd128e0e6701b33006313987089521660208801526040870152166060850152608084015260a083015260c08201520152565b037fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe081018352826104d8565b5190206107a3565b923691610558565b90610987565b909291926109f8565b73ffffffffffffffffffffffffffffffffffffffff3091160361041a57600161036e61058e565b0197855f528860205260ff60405f2054166103ee576103c89798865f5260205260405f2060017fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff008254161790556103c36105f0565b6106c8565b5f7f9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f005d90565b857f91cab504000000000000000000000000000000000000000000000000000000005f5260045260245ffd5b7f8baa579f000000000000000000000000000000000000000000000000000000005f5260045ffd5b7fbc3088ef000000000000000000000000000000000000000000000000000000005f5260045260245ffd5b9a99929598919497909396804211610442579161034793916104a68d896103288c8f8f996102fc9161033e9b8f8f61027a913691610558565b610abf565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52604160045260245ffd5b90601f7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0910116810190811067ffffffffffffffff82111761051957604052565b6104ab565b67ffffffffffffffff811161051957601f017fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe01660200190565b9291926105648261051e565b9161057260405193846104d8565b8294818452818301116100e3578281602093845f960137010152565b7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0060405160208101907f108f3294b22963b9356f452764be73dc21e4d2389608128fec3daaac5494ad5b8252602081526105e96040826104d8565b5190201690565b7f9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f005c61063c5760017f9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f005d565b7f3ee5aeb5000000000000000000000000000000000000000000000000000000005f5260045ffd5b90937fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0601f8460a096956101af999860808752816080880152888701375f87828701015201168201926020830152604082015260608382840301910152019061015b565b9390929491955f809160405189878237808a81018481520391885af1953d1561079b573d966106f68861051e565b97610704604051998a6104d8565b88523d5f60208a013e5b1561079357610767877fa7bc36dfbfb5ab92647d292bea59bd1d96c5d65e33d8901980a2aff2b741ce50948461076d575b60405194859473ffffffffffffffffffffffffffffffffffffffff80339c169a169886610664565b0390a490565b61078e853373ffffffffffffffffffffffffffffffffffffffff8c166108be565b61073f565b3d805f803e5ffd5b60609661070e565b6102fc6108b8604092600e602085516107bc87826104d8565b828152017f5661756c744775617264373730320000000000000000000000000000000000008152206102fc6108746001602088516107fa8a826104d8565b8281527f310000000000000000000000000000000000000000000000000000000000000091019081522087517f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f60208201908152604082019590955260608101919091524660808201523060a082015291829060c0820190565b519020935192839160208301958690916042927f19010000000000000000000000000000000000000000000000000000000000008352600283015260228201520190565b51902090565b9173ffffffffffffffffffffffffffffffffffffffff604051927fa9059cbb000000000000000000000000000000000000000000000000000000005f521660045260245260205f60448180865af160015f5114811615610968575b604091909152156109275750565b7f5274afe7000000000000000000000000000000000000000000000000000000005f5273ffffffffffffffffffffffffffffffffffffffff1660045260245ffd5b600181151661097e573d15833b15151616610919565b503d5f823e3d90fd5b81519190604183036109b7576109b09250602082015190606060408401519301515f1a90610abf565b9192909190565b50505f9160029190565b600411156109cb57565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52602160045260245ffd5b610a01816109c1565b80610a0a575050565b610a13816109c1565b60018103610a43577ff645eedf000000000000000000000000000000000000000000000000000000005f5260045ffd5b610a4c816109c1565b60028103610a8057507ffce698f7000000000000000000000000000000000000000000000000000000005f5260045260245ffd5b80610a8c6003926109c1565b14610a945750565b7fd78bce0c000000000000000000000000000000000000000000000000000000005f5260045260245ffd5b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411610b4e579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15610b43575f5173ffffffffffffffffffffffffffffffffffffffff811615610b3957905f905f90565b505f906001905f90565b6040513d5f823e3d90fd5b5050505f916003919056fea2646970667358221220c1add97168806caf444c53e60cb73ebc715b7f4c2c559f1d28503d7a15f87a3464736f6c634300081a0033'
  says: with this code placed at an account, that account's own key runs the call
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VaultGuard7702 is EIP-7702 account logic: both execute overloads recover the signer and pass only
    when it is the account itself, with no owner, no setter and no ERC-1271 answer, so an account that keeps its
    delegation keeps working and one that takes real code loses the path. A migration notice, INFORMATIONAL under
    PQ-20. The study records three accounts running this code by delegation; no public source lists them, so the
    card names none and says the logic is the contract it describes. The refuter agreed, proving both overloads
    with its own state-override calls, and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both execute overloads recover the signer and pass only when it is address(this); a valid signature by another key reverts InvalidSignature, and there is no ERC-1271, owner or setter."
  claims: "f70702d4bb130856ed30ac1d05652d17f3b4ddc36e9665dd50c245bc47bd1116"
related: []
---

## What happens

VaultGuard7702 is logic an EIP-7702 account runs in place of its own. Every execute accepts a call only when the signature recovers to the account itself; its receive and fallback do nothing. A delegation keeps working; as real code its own key recovers nothing, so nothing runs.

## Evidence

- [The code](https://etherscan.io/address/0x00000000484fb1df9c6682ac252c103b23707c26#code) recovers the signer from an EIP-712 hash and passes only for the account itself, in both execute functions.
- [Placed at an account](https://etherscan.io/address/0x00000000484fb1df9c6682ac252c103b23707c26#code) whose key signs, the same code runs the call; a signature by another key reverts InvalidSignature.
- [The code](https://etherscan.io/address/0x00000000484fb1df9c6682ac252c103b23707c26#code) has no ERC-1271 answer, no owner and no setter; its only other entries accept value and do nothing.

## Reviewer notes

### Mechanism

execute(address,bytes,address,uint256,uint256,uint256,uint256,bytes) and its (v,r,s) twin are the only functions that act. Each runs validDeadline, then the signature modifier, then validNonce and nonReentrant (lines 163-208). _verifySignature rebuilds the EIP-712 digest from a domain separator that names address(this), the Execute typehash, target, keccak256(data), feeToken, feeAmount, nonce, value and deadline, recovers with ECDSA (lines 305-323) and returns signer == address(this); the (v,r,s) twin does the same (lines 341-361). _execute makes the call with the signed value, pays feeAmount of feeToken to the caller and emits Executed (lines 228-252). When the code runs at a delegated account, address(this) is that account, so only its key authorises. receive and fallback are empty (lines 149, 154); there is no ERC-1271 answer, no owner, no setter and no stored key (the only storage is the nonce map).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path that asks the signer's account: the code has no isValidSignature selector, so a signer with real code is never asked another way.
- Ruled out: A stored key, owner or admin: the code has no owner() selector, and its only storage is a replay-protection nonce map.
- Ruled out: A fixed gas amount for ecrecover: OpenZeppelin's ECDSA forwards all gas to the precompile, so nothing fails on activation day with nobody migrating.
- Ruled out: Another entry point: receive and fallback accept value and do nothing, so no unsigned call runs.
- Ruled out: A proxy or an upgrade path: the address runs its own code and the tool reads it as not upgradeable.
- Ruled out: A nonce or a deadline that blocks the checks: each check uses a fresh nonce and a deadline far in the future.
- Ruled out: A second copy of this code: the tool counts 4 addresses running it; this card is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
