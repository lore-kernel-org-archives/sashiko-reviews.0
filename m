Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694289;
	b=OCloQKbvzbOXHvK2Y/reYia0h/Xn9UD1DHtSkCSvriQEuMghdEJ8r6HDL2l8KRlf1EXw
	 OAwb6qcQZqBH7sKVd2ag88FHiSbU/NrXcPVL6gRjTKmv9hXnwoKXdJGnOCod2trXd6SPf
	 HsKq0ZAX3B+i6tU5U5KXcqCFHQbI2meoqafM06TfwoJaQqqeneXtQNn0RgC9FCaBe55/I
	 mWkVO3naZqsmcGCEJmGMTnSZVlrShbHQHsmuPQzSX1oUP2zMfwTk4VbAfUJ49sQEhkJdD
	 ZbmNwI/EVJ4kypDSxh6tPuGYTAz7wa47K1p6B5d3JEIneEZ8VMfLVILJ0E6UwJbcybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694289;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0k7hYxHdp0XXRtROgMvlo4oLcSX8/o6IbjqqJ5HKS+0=;
	b=YwcfutTqtBEfwgMfTUCiXyDa7LACgu4gId16vdvQPDYg4mAMn6Hs4w0y2e4kTCVKPzLX
	 taJKXgVMsDS3/EDLR/wwGUYQrIv0PNEy6tt2I98s9iVsWIrUjKpYqFAWt3vSb5xElS3OB
	 0P48m9vtweAGCD+IRdpLC029ABOb7h1xXSTsOUZ0tl9G0/m/LfCucClzh7fKaSibXC04g
	 HoFWilt4BYBBDF0FDhi+hsRc8GzXpBXD5tL0B786e566wE0LuEBn7hHZMrbat4+8SFZn3
	 DgafTgcD1sP24SWF8IdRPEB8YE3GfDamdsW5Tp7jNk49kKmPuizCWg6o4O0OFTtBKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nMQHR7Rm;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8A0606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 01:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA8A0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nMQHR7Rm
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZddAMbRaF04HmT9dqaj+83gBQiiEpKhtwBIg+slgaLs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796694285; v=1; x=1797299085;
 b=nMQHR7RmSpBvxWBHX4TuNuMmkddBxobOKV/0ULyNpHqOtjrHRQWGBvpOwYW/ggb9nHE3Mv0k
 ClxJEMGyD+FHG9qCssfrrFAQivT+XuTQwkRndntfjA66bboVCZ0jERxpW0JADR1elvHWEvv9uhL
 +MAfXChZmOOlWtJVFz/TbVMM=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 616b75c6d467ae85;
	Tue, 08 Dec 2026 01:44:45 +0000
X-Mizu-Trace-ID: 616b75c6d467ae85
X-Migadu-Flow: FLOW_OUT
Message-ID: <a136a50c-c54c-41a0-9655-7082cc15d300@linux.dev>
Date: Mon, 7 Dec 2026 17:44:42 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3 2/2] selftests/bpf: Test enum value
 relocations of an ALU imm
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261207185912.26513-1-yonghong.song@linux.dev>
 <20261207185940.26668-1-yonghong.song@linux.dev>
 <sashiko-outbox-254971@kernel.org>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <sashiko-outbox-254971@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 12:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: test_enumval_imm() ignores prog_fd and poisoning
>    checks
> --
>
> commit 1a92d823638941ac24df919e7c3956239ea66ddf
> Author: Yonghong Song <yonghong.song@linux.dev>
>
> selftests/bpf: Test enum value relocations of an ALU imm
>
> This commit adds the enumval_imm subtest to core_reloc_raw to exercise
> CO-RE enum value relocations of 32-bit and 64-bit mov immediates against
> vmlinux BTF enumerators.
>
>> diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
>> index 51f42b02a267f..aad90e9dff0f0 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
>> @@ -309,9 +309,52 @@ static void test_bad_local_id(void)
> [ ... ]
>
>> +static void test_enumval_imm(void)
>> +{
> [ ... ]
>
>> +		prog_fd = load_core_relo_insns(btf__fd(btf), insns, ARRAY_SIZE(insns), NULL, 0,
>> +					       enum_id, str_off, 0, true);
>> +		ASSERT_HAS_SUBSTR(log, tests[i].fits ? "patched insn #0" : "value out of range",
>> +				  tests[i].name);
>> +		close(prog_fd);
> [Severity: Low]
> Should test_enumval_imm() also check prog_fd and instruction poisoning,
> as test_early_core_relo() does in the same file?
>
> For out-of-range cases, bpf_core_patch_insn() logs "value out of range"
> and calls bpf_core_poison_insn() so the program fails verification.
> Without checking prog_fd < 0 and "substituting insn #0", a regression
> that skips poisoning or returns a hard error instead would still pass.
>
> Similarly, without checking prog_fd >= 0 when tests[i].fits is true, a
> fitting case that fails to load after patching insn #0 would go
> unnoticed.

OKay, I will checking prog_fd as well.

