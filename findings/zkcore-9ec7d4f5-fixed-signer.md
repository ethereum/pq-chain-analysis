---
id: zkcore-9ec7d4f5-fixed-signer
format: 2
title: "ZKcore depositors can't be paid out once all its signers take real code"
status: confirmed
severity: CRITICAL
justification: "Depositors' money would be locked for good: a payout needs a signer fixed at deployment, and none can be added."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9#code
  copies: 4
  family: 'd74c6c23615d8707807ca97682aa930b'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Pay out every depositor before the last signer's account takes real code: this signer list cannot be changed."
evidence_level: bytecode
checks:
- id: name
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 857
  has: contract ZKcore is ReentrancyGuard {
  says: the verified contract is named ZKcore
  for:
  - name
- id: ctorhead
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 925
  has: constructor(address[] memory allowedSigners,
  says: the constructor takes the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 934
  has: signers[allowedSigners[i]] = true;
  says: the signer list is written here, in the constructor; no other line assigns it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sigs3
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1117
  has: SignatureVerification[3] memory sigData,
  says: WithdrawETH takes three signature entries
  for:
  - what
- id: recover
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1241
  has: return ecrecover(prefixedHash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: signercheck
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1205
  has: require(isSigner(otherSigner), "Invalid signer");
  says: verifyMultiSig refuses a recovered address that is not on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: multisig
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1043
  has: require(isSigner(otherSigner), "invalid signer");
  says: sendMultiSig also requires a second signer's signature
  for:
  - what
- id: chorc0
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1004
  has: function changeOracle(address receiver, address fee) external onlyOwner {
  says: the owner can call changeOracle
  for:
  - evidence-2
- id: chorc1
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1005
  has: ORACLE = receiver;
  says: changeOracle sets the oracle
  for:
  - action
  - evidence-2
  - what
- id: chorc2
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1006
  has: FEE_TAKER = fee;
  says: changeOracle sets the fee taker and ends at line 1007 without touching the signer list
  for:
  - action
  - evidence-2
  - what
- id: oraclesigner
  call: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: isSigner(address)(bool)
  args:
  - '0xdf449abb60a6d525a2ac883a5ffda5086327496f'
  is: true
  says: the oracle's address is on the signer list
  for:
  - notes
- id: oracle
  call: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: ORACLE()(address)
  is: '0xdf449abb60a6d525a2ac883a5ffda5086327496f'
  says: the stored oracle
  for:
  - notes
- id: nosetter1
  selector: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: addSigner(address)
  absent: true
  says: no addSigner function
  for:
  - notes
- id: nosetter2
  selector: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: removeSigner(address)
  absent: true
  says: no removeSigner function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: who-sends
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: 'zk.sol'
  line: 1119
  has: 'onlyOracle'
  says: 'only the oracle sends a withdrawal'
  for:
  - what
  - justification
  - notes
- id: deposits
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: 'zk.sol'
  line: 988
  has: 'UserBalance[msg.sender]'
  says: 'a deposit is credited to its sender'
  for:
  - what
  - justification
- id: emergency
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: 'zk.sol'
  lines: [1294, 1302]
  has: 'msg.sender != 0x0e8dFF3c0A7bfEb5709E4d23Fc47bE2ccD77d39B'
  says: 'one fixed address can take all ETH without a signature'
  for:
  - what
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000009ec7d4f5f0cf71b722b3ef167631f85434deb9c9"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7a686f31c1de31e3c771604e3d9c6d795771a258961e95d4853a8ecb5d4c1ab2"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000a50ac7ee1f20d06542304b7d3c346ff407031dbd"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7a686f31c1de31e3c771604e3d9c6d795771a258961e95d4853a8ecb5d4c1ab2"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: signer-2
  call: "0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9"
  fn: isSigner(address)(bool)
  args: ["0xa905988855d46c14e1b0fa3a8edff7d497e10c6a"]
  is: true
  says: "a second account on the signer list"
  for: [what, notes]
- id: signer-3
  call: "0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9"
  fn: isSigner(address)(bool)
  args: ["0x3ef390b8cebbae67e62f51ef59b6fb600a83f317"]
  is: true
  says: "a third account on the signer list"
  for: [what, notes]
- id: same-signer
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1207
  has: "// require(otherSigner != msg.sender"
  says: "the line that would refuse the sender as a signer is commented out"
  for: [what, evidence-1, notes]
- id: only-signer
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1245
  has: "private onlySigner {"
  says: "each entry also requires the sender to be on the signer list"
  for: [what, notes]
- id: only-eoa
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 861
  has: "require(msg.sender.code.length == 0"
  says: "a payout is refused when its sender has any code"
  for: [what, notes]
- id: created
  tx: "0xc21a0708f235b523ebb76961f9df3e237a268b8a78b3d1ecd6e3b78a8c661a2d"
  ok: true
  says: "the creation transaction, whose constructor arguments name three signers"
  for: [notes]
- id: one-key
  call: "0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9"
  data: "0x945cf4e50000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b01f4c099afc69afb80d3277ac8a2f9af0fe4f4400000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000bababababababababababababababababababad1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000041c51ac19bf5262cf7d5b49560a2330d85d7602d49a76361a363166a9b93bedcc145b8921fd8bcf0adc11a2cd7336f9d86e7d8cdaa40e3faf881500b5db900a66c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004157d2ef2d6f78ea5ea6e216ed7f0476b27d7b746a5223eb16bfd20e4f82129b6a4be5191a5ec9670d3ea9dd503237eca22efed7ac224ed08948ac9466f1decfc01b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004190bf90663262017003c6fc7c88c3f420a30567f18657da47bb1a1947d52292bb0f078d6b06758a27e6097a4014bd9996077e0505bae593384bd1d49f694266eb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e940f65a57a2225cede7c35f96cf70aa8f0b0cda2607c6da706cc424559a04cf20d242039792cf3779be1d348a9bbcc50d9b09184042c446670241116484ae1f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xb01f4c099afc69afb80d3277ac8a2f9af0fe4f44"
  override:
    "0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9":
      stateDiff:
        "0x9870cf77ab357dc724901043c2a0650c647de5e959f8e7258816ed6881983c73": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000000000000001000101b01f4c099afc69afb80d3277ac8a2f9af0fe4f44"
    "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2":
      stateDiff:
        "0xb88b915443465117b328d21885f90ba1d4d99c5a853531e4e5ec8755dbc160ed": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  is: "0x"
  says: "with a test key as the oracle and one of the signers, and 1 WETH in the contract, a payout that this one key signed three times passes"
  for: [what, evidence-1, justification, action, notes]
- id: one-key-refused
  call: "0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9"
  data: "0x945cf4e50000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b01f4c099afc69afb80d3277ac8a2f9af0fe4f4400000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000bababababababababababababababababababad1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000041c51ac19bf5262cf7d5b49560a2330d85d7602d49a76361a363166a9b93bedcc145b8921fd8bcf0adc11a2cd7336f9d86e7d8cdaa40e3faf881500b5db900a66c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004157d2ef2d6f78ea5ea6e216ed7f0476b27d7b746a5223eb16bfd20e4f82129b6a4be5191a5ec9670d3ea9dd503237eca22efed7ac224ed08948ac9466f1decfc01b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004190bf90663262017003c6fc7c88c3f420a30567f18657da47bb1a1947d52292bb0f078d6b06758a27e6097a4014bd9996077e0505bae593384bd1d49f694266eb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e940f65a57a2225cede7c35f96cf70aa8f0b0cda2607c6da706cc424559a04cf20d242039792cf3779be1d348a9bbcc50d9b09184042c446670241116484ae1f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xb01f4c099afc69afb80d3277ac8a2f9af0fe4f44"
  override:
    "0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000000000000001000101b01f4c099afc69afb80d3277ac8a2f9af0fe4f44"
    "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2":
      stateDiff:
        "0xb88b915443465117b328d21885f90ba1d4d99c5a853531e4e5ec8755dbc160ed": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  reverts_with: "Non-signer in onlySigner method"
  says: "the same payout from an oracle that is not on the signer list is refused"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9ec7d4f5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZKcore (verified on Sourcify, zk.sol): withdrawals and signed transfers need ECDSA signatures from
    a signer list written only in the constructor (line 934) and checked at line 1205; changeOracle (lines 1004-1006)
    sets only ORACLE and FEE_TAKER, so no function can replace a signer: the issue is fixed-signer, not rotate-signer.
    Migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Holds 0 ETH; no signed operation recorded.
    The refuter agreed with the bytecode draft; verify_card then rejected it because the source is verified, and
    the card was rewritten from the verified source (code, evidence and mechanism) and resubmitted (accepted). Open
    question kept: the signers besides the oracle.'
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm only the constructor writes the signer list, ecrecover checks each of three entries against it, one signer fills all three, and changeOracle leaves signers untouched."
  claims: "0f83bfd150278e92253947a5e711b213e63527b6460c95f7120975ba24a31bc3"
related: []
---

## What happens

Depositors are paid back only when an account on a signer list fixed at deployment sends and signs the payout. One signer is enough, but none can be added. Once all of them take real code, no payout passes. One fixed address can take the deposits, but only to itself.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0xa50ac7ee1f20d06542304b7d3c346ff407031dbd#code) recovers each signature with ecrecover and refuses an address not on the signer list. One signer may sign all three entries.
- Only the [constructor](https://etherscan.io/address/0xa50ac7ee1f20d06542304b7d3c346ff407031dbd#code) writes the signer list; changeOracle lets the owner replace the oracle and fee taker, not signers.

## Reviewer notes

### Mechanism

WithdrawETH and WithdrawToken (zk.sol 1111-1165 and 1055 on) are onlyEOA and onlyOracle: the caller must have no code and be ORACLE. They check rapidCline, a signature of the caller itself, then loop over three SignatureVerification entries. Each goes through verifyMultiSig (1181-1210): recoverAddressFromSignature (1211-1242) applies the Ethereum Signed Message prefix and calls ecrecover; tryInsertSequenceId is onlySigner (1245), so the oracle itself must also be a signer; line 1205 requires the recovered address in mapping signers. Nothing requires three different signers (1207 is commented out): one key that is oracle and signer fills all three entries (`one-key`). The creation transaction names three signers, the oracle among them. If the oracle's account takes code, the owner can name another signer as oracle; payouts end for good once all three have code. sendMultiSig (1018 on) is onlySigner and requires one more signer's signature (1043). The mapping is written only at line 934, inside the constructor's loop over allowedSigners (925-935); the only other uses read it (917, 1168). changeOracle (1004-1007) is onlyOwner and sets only ORACLE and FEE_TAKER. Under EIP-8151 a signer whose account has real code recovers to nothing and fails line 1205, and none can be added. DepositEth credits the sender (974-992), but only the oracle sends withdrawals, so a depositor loses and cannot make a signer vouch: third-party. EMG and EMGToken (1294-1314) let one fixed address take all ETH or any token without a signature. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL.

### Checks

- Etherscan shows source for 0x9ec7d4f5 only as a Similar Match of 0xa50ac7ee: the same code (`same-code`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verifyMultiSig has none (1181-1210).
- Ruled out: a setter for the signer list: signers[...] is assigned only at line 934, in the constructor.
- onlyEOA (line 861) already refuses an oracle with any code, an EIP-7702 delegation included, whatever EIP-8151 does.
- Ruled out: deposits (DepositEth, DepositToken) check the depositor's own signature against msg.sender through rapidCline: a separate issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: depositors lose and cannot make the key vouch, and no direct call replaces it.
- 2026-12-27: source facts corrected (#5760).
- 2026-12-28: INFORMATIONAL to CRITICAL: depositors are paid only on fixed signers' signatures, and the emergency address pays itself (the census's rule on #6055, #6070).
- 2026-12-29: one signer is enough for a payout, so the lock comes only when all three have code; still no update path: CRITICAL stands (batch 30, #6034).
