Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060014;
	b=LbDLX6VMZMT5lIsubU4rZXTlrw/D+0RFgjwmuh+GzvMMu1SxrbzE4VHoA9+05BSEg3vR
	 LIXk75f4YaDq4Sbyso+cKucokUkQN7YX1TTtsUUTAQp2rRsNbWzR3ojMEIHT169whtgpt
	 qIVtNGjhHny6qsPOCuSXKbPHY0XGHdvmCnff3eJjiwsF4IUexScXV7Db9MSg7eZfIy0hX
	 XMIiU6U7yaLyH7XR90XtW0nvqy/UR5NgzGuGLad8ez77WjniVi71xOQod2kfXLj9QEEvk
	 qqRRHUOvx8sna4HXPt0sENnoKVcla3OC+tBKEr+jKb9weOX9qseiLiKvySPS9s1ICRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
	b=rQiCvQNtR5N3S14TWaWlZMXnelrmKd44HLIYDlql2tJ/9QadY1rUAE9dzAzRJJjrqJK8
	 p+MEG75lPL8yqSAS69JA1bdPl23rHwvUODe1mQ6Bg+cN8U0wXvpJopYFCuTE71LZzHq2S
	 DI6AMtvH/krS4bbcy23pglLzMi4hMObIKbsxPFq2dLxFob/RVry2Juo4M4+cuFXOC7TCs
	 f3e4gXE34wsAPkU5JXKtzxwrU4eL2Pkfkkng4I7HoIKHadodK+OjDjLbjmP5OPd/0nnRr
	 MQ5bkPywtEQlkVqpmFLfbgCV9F21VrkecFnr/G7MSnoD/ukjsjq4gFaLdSgGKj//r5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SroWix7A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E53606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 21:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E53606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SroWix7A
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3040867c88.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 13:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798060013; cv=none;
        d=google.com; s=arc-20260327;
        b=rCDw2XcI4dfHMe3Yz8lMBAI5IOhklaalJGHxYrRrUqrJI93kLDJ0CFBeSIqNk7mBgq
         f15a4vwrD9/hDZZJ+ecdFV6n4yo2oIIV0uIl0z2xmSomcfOoj8v77wdLNvrNfsQwSAho
         DxT32K0bmCV3nqjm1RE+t+c1rsHGWST4cFeKMmq1wcjER6nOmm9AWcQH+gJWHhxcnzaF
         7d/dab3Px3O7bbQMKGn8LBxylOjDSq/HnmsKJb+/Qg+5sJXyfrMjSirc4am+0dKTk4xd
         fMVYo/d2eUlwGhJACFayjidqG9odV7S+Dg8qhhTPoacF/sTvLM5tpBEe/p8kwL97xiCa
         mmfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        fh=IR1rDuToAAiAtWInYJmPOm/ow6RtsL0Gcrm4PmYOBfo=;
        b=n/qXgdTcPtHtBPin+Sb2S4PCsqxA0iC5YyLET19geNWOgIiOH/3y+haSodlduTQB98
         rKV2Lwpjdj81H2bkBNSvLZkhSYMWize0/we004kP1u1ye36ZjhNpW+0heX6Spkjypc3g
         97IqmZt/luNb/yqdgN9XWAqUwJ+b7pOgfnrSz2m7DKvHbfjCrf5cjxpMOQV9uWi28GC5
         9+eu0fG37Sr+/LYaLhEmD4b0tMc4RFlw3mZMLQrLxmtLPlOOjiPelP/Vg+yxiGOR8Xsp
         tfFgh02qOVSM42VbOycUsbXuxpsKHEMRbJjwiqiCoJAVWajWXy48UlOKpay4Ap5R6/T6
         jz/g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060013; x=1798664813; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=SroWix7AKCPmAZEhR2qWH6oQXyJoWCw/rnlGCv+xlh8fz9M34dE8kC4SIhzJmDvDf3
         0OupCjwCrEty6cYXamsttQdjjgN2+tOSpKYIt0dKRiAPFZeqFgASGHSS/rb0nKi2hHN1
         mOXpUJY6n8Hawva0vWvXfA0ioIUadRo0O98nFXHXDsBKV7HpkyTjPa+BcpYIbbw3UL5w
         FS/AnvkiuJKw5pwgRSiyyOEdFHwp4xqkwuROM/zmCIZ+FhpVj7IQTJRZS4F24sKtqZpq
         Fhszh7ebuU4okHqyn/vzFE0+fdE/dJ8I3yzb+F6lamirZeMYJK7X5cUU15gU131SvxhD
         Wo9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060013; x=1798664813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=P3ItQZ7EylDJrZrFwGn+FyYZ1riyVaIa+rY/wPw8F1YUZlwPmF44vsoToxot6DzohB
         6YX3xruQaubf5bR8zbjQigrYw63BNPwZnG7oMu0vH1T7MUd6E2MpbwolJb4op2xPmOBn
         b3D1um/4NP8Lta0yOapB82CXzJ0lBhyjZ0aFC8Y8aBg/biaciw0RH3DHjX1Y1LkdK2gi
         Z4ziIMxxG22EF38AXmh5GHq8c5aWJgkQ/Lkhc9rxTcyqTsnUvx9vVp3n8+8o7sMDDWzH
         6imldUpYqf9/8Mm5CmnOG3ETWg7u07pq9AAMCIzIPSpYpr4xfBlp/XNmDVV361AYalNd
         XCCw==
X-Gm-Message-State: AB4q+uEaiNC+2w+oP9ipwh4nYGfLH9w6MALb3I4B76OZil9m1mtJwNAb
	yU/pHtdKz6wiF3mLoWr07/ddAubkDmoaM2mAwTRMaTuqcJ1EeAZ0Bk9HUZEUk8eNUvlDHDAD23a
	GnOKtheUUq0nHTbpKIxS9uv/9/KBW8MsXtL41AH1WTA==
X-Gm-Gg: AZFdTZc4XZc2BVj8bboc06ULZPGeVFQCmqqS2VUcsu6x6d3wJj5tGeK1GRSVC1lz5w/
	DeSQmF4Ovdmvj/xI6eke554fBhA1QwJI86I5bG9kxfrw2ZoDor6Zoe8JZ/1taq95DKrXAOFSo6P
	W8AEIlAJXIJAFaNo2R2nx2EnACzwbX7OIcRAzH1FPolOlqIZ2kGOH5ltbnHBwlrEN/xReMDrzod
	C/seO0fO2Sl6UqZ5KP7iO//85xtXETlqU7TlMmj6REvWixXBm15pLzL7wesZRi4NcmuVbCcMXgk
	RgLkaGCrn4nGEewpMjtVzU6DL0Xi3+eyYvpXV2xm+ShnKzkAr7d8Y3Kae4i31RF5H95YvAUe2KL
	nvZtdeVVOuHAkWmeOk9lsbVdMhVAO8/OC/qm/M9c/vrDhfIRiI+eUV+46bUC76CbGHbK6++99fT
	5nuOA0Vf6KElCf+9c6vMCLiiCwT69g1Q2+DpjNBidtftT8CHg=
X-Received: by 2002:a05:7022:281:20b0:1b5:5915:bb34 with SMTP id
 a92af1059eb24-1c9b40ec12fmr5876314c88.4.1798060012858; Wed, 23 Dec 2026
 13:06:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222173018.679096-1-yehoshuapw@gmail.com> <20261222173018.679096-3-yehoshuapw@gmail.com>
 <sashiko-outbox-284744@kernel.org>
In-Reply-To: <sashiko-outbox-284744@kernel.org>
From: =?UTF-8?B?15nXlNeV16nXoiDXldec15o=?= <yehoshuapw@gmail.com>
Date: Wed, 23 Dec 2026 23:06:39 +0200
X-Gm-Features: Aa3M54o37uBI_aEnKStDu4StjxPyMq6TQHHAdJJ6gCPSlXRHIdsaYRgR2Y36_S4
Message-ID: <CAMcanRVjbxQrQ_sfpemUu6ropSvOGHBE9MRT=7Mj+ox7epocUQ@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, peterz@infradead.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, x86@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	jpoimboe@kernel.org, xukuohai@huaweicloud.com, shuah@kernel.org, 
	naveen@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function

DENYLIST does not work here: it only applies with -d, so manual runs
could still fail. From reading the code, the redirect subtest would not
pass on arm64, loongarch, riscv or s390. Leaving the guard.

> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()

v2: added a reason when the fail_function inject file is not writable.

> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall

v2: fail-nth is opened in advance, with no other system call between the
write and nanosleep.

> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()

v2: added a reset right after the call.

Also in v2: fixed a crash in patch 1, which is why BPF CI failed. Since
commit 71531b583c94 the size pass has no image, so two stores in v1 went
to an address near 0.

On Tue, Dec 22, 2026 at 7:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function
> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()
> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall
> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()
> --
>
> commit a75fbc2643cf08409cb16eb3a5fb4528022f9a53
> Author: Yehoshua P Wallach <yehoshuapw@gmail.com>
>
> selftests/bpf: Test fexit together with fail_function
>
> This commit adds a serial BPF selftest exercising an fexit trampoline
> attached to nanosleep together with fail_function in both the resume and
> error-injection redirect paths.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function=
.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > new file mode 100644
> > index 0000000000000..84601cf4b51ad
> > --- /dev/null
> > +++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > @@ -0,0 +1,59 @@
>
> [ ... ]
>
> > +     if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
> > +             goto disarm;
> > +
> > +     /* EFAULT, unless the call is redirected */
> > +     errno =3D 0;
> > +     syscall(__NR_nanosleep, NULL, NULL);
> > +     if (inject)
> > +             ASSERT_NEQ(errno, EFAULT, "redirected");
>
> [Severity: Low]
> Can write_sysctl() consume current->fail_nth before syscall(__NR_nanoslee=
p)
> runs?
>
> After write() sets current->fail_nth to 1, write_sysctl() still executes
> close(fd) and ASSERT_EQ().  In verbose mode (test_progs -v), stdout is no=
t
> redirected to open_memstream() for serial tests, so ASSERT_EQ() flushes v=
ia
> a write(1, ...) syscall.
>
> With CONFIG_FAULT_INJECTION_USERCOPY=3Dy, copy_from_user() during that wr=
ite
> calls should_fail_usercopy() -> should_fail_ex(), which decrements
> current->fail_nth to 0 before checking attr->probability =3D=3D 0.  The
> subsequent nanosleep then returns EFAULT and fails the redirect assertion=
.
>
> Writing directly to an already-open fail-nth descriptor without intermedi=
ate
> stdio or syscalls, or using fail_function's own probability/times/task-fi=
lter
> attributes with /proc/thread-self/make-it-fail, would avoid consuming
> fail-nth early.
>
> [ ... ]
>
> > +disarm:
> > +     write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
> > +out:
> > +     fexit_sleep_lskel__destroy(skel);
> > +}
>
> [Severity: Low]
> Should teardown reset /proc/thread-self/fail-nth back to 0 when inject is
> true?
>
> If nanosleep does not consume current->fail_nth (for example when
> kprobes_all_disarmed is set and fei_kprobe_handler() never runs), fail_nt=
h
> stays armed at 1.  That can fail the disarm write_sysctl() and leave the
> kprobe registered globally, or leak into later serial tests on this threa=
d.
>
> > +
> > +void serial_test_fexit_fail_function(void)
> > +{
> > +#ifndef __x86_64__
> > +     test__skip();
> > +     return;
> > +#endif
>
> [Severity: Low]
> Why gate this on #ifndef __x86_64__ instead of using
> tools/testing/selftests/bpf/DENYLIST.<arch>?
>
> Per tools/testing/selftests/bpf/README.rst, per-architecture exclusions u=
se
> DENYLIST.<arch>.  The test is architecture-neutral (arm64 and s390x also
> support BPF_TRAMP_F_ORIG_STACK, and kernels without CONFIG_FAIL_FUNCTION
> already skip via access()), so hardcoding __x86_64__ blocks other arches.
>
> > +     if (access(FAIL_FUNC_INJECT, W_OK)) {
> > +             test__skip();
> > +             return;
> > +     }
>
> [Severity: Low]
> Should both test__skip() paths in serial_test_fexit_fail_function() log w=
hy
> the test was skipped?
>
> test__skip() only updates the skip counter without printing any message, =
so
> kselftest logs cannot tell whether the test skipped due to the architectu=
re
> guard, missing CONFIG_FAIL_FUNCTION, unmounted debugfs, or permissions.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222173018.67=
9096-1-yehoshuapw@gmail.com?part=3D2
