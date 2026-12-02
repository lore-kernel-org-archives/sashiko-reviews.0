Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796171520;
	b=N5LqHnpLl2iIYDke+nPJOsygMeWOOABNwgHMrQjSbZ56OyllVoboUUzYTEc/FhtMiOTl
	 ts7F6MJKztLY6dkRq6rQt6ujMDXqbHtMUlNIYZ4ShZXZXIDshxp6ez5npIv8jAbpepOmt
	 TxFQ/S5l+kb4uidgVKMl/jozvTStyoH0/j7J2XtDl8mdywp1jExVG0llaXSPESvfsPBW3
	 mm/6ARvfl1b8Pa/uu1qOc7ngEN/kdkw16YPX9zbxZYG7oqBVLf6ZsngvQhXZVqv/T/Bil
	 YASrB3sYnadlVZsOgDztXnpgf20djcny6f31UeF1ahOguHVKK+5F0bQjXaQbEcL0O3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
	b=NaeKVBsRENtrOmkSN7H39pCPsJDdMsF69OdWmkkYwLBMkIsqFmqR+AAyzrqeOeos02Cb
	 GSSYMNBzuJ+UaJv2pZ7NqoR4uKb4PvmPS0XIWJmeoVdsA8rcUWwCMQVgFmLyIweRfgfG9
	 AvHnlcYDRwMHBHlZObJbZ9X5KauIpkKd6DrQAgeosleBRn2cTH2dVdLqeNsJDDob0kzn0
	 Ha30aWWOdLDsUWFww4PrIfARaHj5tVpaATnai+cXf7bdLZNdmTXTWuxtys/oK2Yg1rrfY
	 1DVn5SrfMsUpaA8LRfN3LQCuGxPy465qaERjkob0LbxUaV/unQWTTmJoDb7Spmmx7aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CTFMcBXB;
	arc=fail smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05369606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 00:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05369606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CTFMcBXB
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c511c0e2826so1449041366b.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 16:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796171518; cv=none;
        d=google.com; s=arc-20260327;
        b=FifP6cf0ZwCfs5Geq+HawfAxKyjZsbITL0wLI6Gc4jJDHyIYCRzH9Tb1OsCbP1jQl1
         FkTn2SRNfDfSwgwvoG2dUUI/VMpjQ46W837foNA/LubfrCtQf1N0XEJ0BnKiuledEcy6
         W9M/YIhZkmRhRzOLJgVwCjvZD71YCMRdtvhgYboGO20OAZz2zazbSyAOjR7rO+Y4xOh6
         YB/W9QwYwpih3LxAwhr9tP+t6yINBJV8UGWpDcOlxL48SgcsiNCcDUe5fnm8Wun2qM0I
         qfqeZqJpPhlEWCb72C+65E5l+r1XB4KSkcf1fWeRjSJCXAaq1fegCSChl6fbTazy5ocv
         HVFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        fh=7oD5Q4OvqIf07RV1t/JfnEofwSn+e2zX0+y6pJ4VspM=;
        b=cvCzb+7f4XIm2hPv3zsVFfkKCnFijyrXcdc0NRwP37s+r+LkJcwkuJC5UJ2Zc7CNAn
         +gsl16JLJ0H/W02dxhh6IdYcgz9k7V8ZhBX9x92JWpA5ADWY/TPNACItGzLyJqTGdAyy
         Ehwem3xmpaDk+If3SUqb4Es1gaC015UBo14FccWUwuhckd05VwLaudTfzfiwwfpokecs
         ZOJGCBo9jfhTG3lSC1XH42IZ4q4f3//k1QK6C3gI9pnU1XuR5+XMhJ6R3iEts/shJzQx
         vz8efjLs8cljTn4ie3LO/YtOMaqmHMB0gNlGU5u4o3kC80RibULMJC19e943H6sJ80Mr
         CRQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171518; x=1796776318; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        b=CTFMcBXBCYl0fnrbz8y7R42w/joNWiWrUXUOxsqb/e4hoVaqX78eBZHL9ZPuKysy6v
         Kd+N8FbMoQvvbGeV2ipUAvEn6nmYH2CfQSiDB28/jahShT3nSGaEdtb5ZkDsppaVf0uO
         ETdmP/mLPm/tH3lKCQQC+kkeidf6O2iFgCGgNJ13qealT4Cdu51e5yoH5IcA+f40T2KQ
         5jpf2FOagiZGsr6hdO0Bdv1gpDtA0cB0MBgkiA5YypcrvMMo6MIx1tDtn8gdA/ALgkwW
         jMT6CQY0BW9IVcJ/qg2Ylp3aWqeZn67ZpE51CbYH7wHLdzljj/catOwTj6ecsN/kfKj3
         56vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171518; x=1796776318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04RTsxgjiD5XpWjMdMVzSKEo6opvp9lZoSVfWu6jnmQ=;
        b=01s782YOEXTdAT70xB4LmD2M9T7zPIxH0fKg9DwgnymfjUPmTjXmKs8IVMl6XawcZO
         nmWcuBjjhKkoFxjDH937I/VvXuCVHNM5K4XR6EAqVMI1SuvLVVMirChiCEVZVBNGMzbN
         nXlAekAf7QjZ3bHUWb4W9NavHRTIUY9lE/Na5w1fkgSZvfDlCrH0kTr1AfbnhkMIE27S
         ca2dA0zQ2iH4axx32ZLdZPwwrbWtb4sKw0Nbti4rPdnEH1/MM/JS2MdMv5ZQU4gCqtd/
         CXqe4lA6DcXS2idYA5DWL25Ls6u/1+h9WEmAJtDcokpdbua/M9WgoqpB3ygLT5FFGIaV
         xTRw==
X-Gm-Message-State: APuU4Z+QzbDA1BSMmqvL8wluC1ceqDSOF0oZf6RGgddH2GAMPBM99T6U
	WtMEfU5bHLkjpZi7sM8A6JkAVAyhb/zIBTU7qwSQrEqLSDwqBKVWIqEmncZWF1TH6hsmYHmUvus
	M5g70GS3FTg8u8GRZBrCfmx2pNyMk3bcazdLMxbDF2sqZORgW9jjYOiMc5yM=
X-Gm-Gg: AZFdTZfukTwvWsMjxaJWCheHySzCAK+GjnEAT7RMP9o56wgJWKjq8NgRXX4MEx6ovB2
	/6dPReof/Ax+j43HMnjjs6Y/qlfbM/2Y3XQjtxRTkwG2pSyw03dxYAAF6OJz9ZnEDZLyHRQadvO
	rg+zR7R7mUnDh2Myf6uw8sIppTDmgqqZsoQyPFHHGjcAWXLLS8FtFn6+Fnwl+hDMewVqzfBK5KW
	tRy6HAeJ2jrH2STj0HGsleRZ2xFpz5RGUOJ2y7DdSUFMQWWXr7L0ZZbakQsd0au/S9gKafCCdXT
	/KyOxykoMis/UL0sHKmCdqm67PBgQf8Bl3RiBRSEM0ptz1gG2vEvgLjuOKtXIGTVv7QlB3WYDir
	tzvJwhb+V+LGDNI5iFWIKsGiNKPMdXm196blwzT+oKu4sCSODD48P0oLBm50kucnJRhOoLKc=
X-Received: by 2002:a17:906:dc91:b0:c40:231:6ea1 with SMTP id
 a640c23a62f3a-c513ac48cd7mr2968169966b.43.1796171517998; Tue, 01 Dec 2026
 16:31:57 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <20261202001344.2721429-20-wusamuel@google.com> <sashiko-outbox-244500@kernel.org>
In-Reply-To: <sashiko-outbox-244500@kernel.org>
From: Samuel Wu <wusamuel@google.com>
Date: Tue, 1 Dec 2026 16:31:45 -0800
X-Gm-Features: Aa3M54q6o1KFyBGdor4DpMeglHk1Z9MMrpjSjx8aJxsAQfQnnje9Vrt0MZLCqO4
Message-ID: <CAG2Kctro7fSAdtHwp23iEZ4EyVJMcmyj38g=iP2vgxgBwKobKg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 08/10] selftests/proc: Add KALLSYMS_QUERY_*
 ioctl tests
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	Petr Pavlu <petr.pavlu@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> [Severity: Low]
> Could this test use kselftest_harness.h (FIXTURE() / TEST_F() with
> ASSERT_*() and EXPECT_*()) or report results through the kselftest.h
> wrappers (ksft_print_header(), ksft_set_plan(), ksft_test_result_*(),
> and ksft_finished()) instead of running sequential raw assert() checks
> in main() and exiting with a bare return 0?  As written, passing runs
> emit no KTAP header, test plan, or result lines, and failures abort with
> SIGABRT instead of reporting a kselftest failure.

Intentionally used assert() and return 0 to match the existing tests
in tools/testing/selftests/proc/. But not a strong preference, I can
update if others have different thoughts.
