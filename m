Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223490;
	b=hxp58SfvlEkfZVpXQESsX2oipbDZhgsudggo+sfjLH2ccqYd/2HbaiSI4x/izbUWuHai
	 Lc00VI7B458n9LqL+jRB5aMGhn95dh8hA9/3dfkvaMLVcAZ6xDIlfu7/VciYKfnJegmQW
	 2MgK3vytYmY+ADRxqlUnZUCeuEpuRvVNS9yzGG414oSC79NhS/gqHfdyFWZOR/+T8N/ar
	 d3YFzyCnnpUC2KR/Z3sem/NFhv8xcA03it8Uo0zgxEzgdh/EuoCmM7bUqtAvE5IdDzF2u
	 yVJDO9SNNo3cL9Q53RFmjrET9KkjF7y5FhOpePmp7FnyEAtHoz59vhWKC6h6YBsNIOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
	b=4uaKo8MkZYsqp5YZ/FvCFTRc2asKRk/Uicm2hQZzSw9ItjZWJsg0fRbVD9pgdpZLmgwu
	 YAMPBt9ZHLq7UZhT8dD5sc7vZSDuQ6/UtzF9XEJYEdHPtXNRjU4ZaCvxbLJIuwxkymkO8
	 bILgF4DT+n5td3sSjIpyEc0YX0/gIjxf4TCgMx1VAMXm0uyzBk9IaY8ZCJp+XeBq1hYp4
	 V7A6bqcj9b/orN419xmzhB1lpXbxLQ7/3yGAfMBUeE9TZ0y0zZ4xoJrl1ckVptQKOYChn
	 rxg7O31PWPGHaGT/EP3wZEebxuNkQHZUPOEoPXMwDTxglCyVTCv2pL5TzHjtkdjXqAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dHub2OeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE64606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 14:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dHub2OeS
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so11185457f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 06:58:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223488; cv=none;
        d=google.com; s=arc-20260327;
        b=C1OyYG7znNozyjMgCrEWmEO4ZYAJD5zD0Mhk9OyelOBWW02UkQkaW4XzuFtG9bNZUA
         huwCgkkn7Rdf1Bb+iF7fqo6AcS5KZR11Vt6OehP8cgmgMqIlXj/t7Dn0+TY2WL3JYDmF
         y3eKLs+mU/U5d7QVwqBlmVzYwo+gb+DzAbYSkvreQSwa8ig37Siu8zZ3nZfkcXdgZCPD
         2OCKpTByvFncyz0B1pBEVH/K5XkPnbMy/BKmG6lE1wUchYvPWIXzIpb4xLfnkmrNjxuK
         76Fw+YmF5BYkzbVl+a+NQpJvMQUT/j9bEdzLTqRizsIBRWc18okXCLcFd2+MyxVPCNDW
         3mGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
        fh=NRNWOKAh0fJRbgi+4yrQuRUDKFAN9CrI/dva5gfE/dU=;
        b=ixUTVK9fVVq41m4+UrmPGE+rAFKAcyfTgVGhENcDZmskximmeiB1+EUrOey8tFZ0QV
         33AQCAlqrRCM7gpPYcDtP6keKAioIkPPvacykTgrK4HoICFITxHqtuiKXpPXU14ArK3j
         h/8eCJpxE/xmRKXhWUviivBUSKIdwJdSd+8HPdOt6YzTxcvMuWk0GpQvyyiJ06Dt1H2C
         UHDi9SJUB3ClsJ6BjLZFVD6IyMHuWPhfhjtjXkJc4i1qBJdXxMkitwkRDxjXBPIrFZaZ
         J+XZPjh1vYYzjrI3rzaCwtZ3M9dKl4+AYDaxlexC0IhNke20CgXeREFAeNrdGFnxt9T6
         HSdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223488; x=1796828288; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
        b=dHub2OeSRt79icgxQFYC45LbldU2poYumOgJOCLCHmNOD4bUM+2hw1Kp35jofE5ijq
         KI727F5EPKkHUfnZrZ+6JdVWi7JI/MjM++ev52XS48ewHnlBrhWu+Uv3zVzGD2y3OVOI
         BqPxObrefiuiyaZbr6N09wjRwJLsxt8qHb2lJpdSzkOeoGcu+6LVgvCUHCSsE2lI6VNP
         TK+UqUq7enDm8VK3GRDdbHuyikKrlmW39neDdagc1ZfVxXTiWEwXeiuU8UbPd1AbyUD7
         q440gNjuvEp4ik//BrFWCE7a/H/8NEkGSssk8/cW3WTOU+y6Nvjc4iaPy/zbNNkvKqyP
         qjjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223488; x=1796828288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
        b=ayNrYTUBw4eK4hMGE4m3UKLTlTPf2RHqdRyFQrzRrettlXnUnbjl11HAVhjFqb1JSC
         qVo9BpQ0qiXeYSn3/bTuu0zn4q+QUpHicZy7tH8959vx3O2QjL7nu6Qu8jUQakCpqy9y
         zSDqZ+pA0xIeyEQcmcfdKiaFkd4sty2mcJ8X2wm+QEVZSoRE/y6aNV77ls5hDZ/22B4+
         BbwNJUme81X80sQYJPcx0h52/j5wAt9g3nxiCTVbX6ZUAIXWL6Kyca45qw/SIBEeQq7Y
         1Xm5E5lFsk4NFLi+s6qosGQqVvYTiL1GTEyzbk3uS+aIvmW7YmlwF29NOfaXu1j9yH7I
         tU1Q==
X-Gm-Message-State: APuU4Z9JMhtxUZp6659L1r3IOTB4m0LCzzrIR/NiPk5BXjmEFMgYAgWw
	uVjnK95Nxsu/U83stVvcGlGnXelz6kcdNQL1oGD0VphVmmYMuNd59tM21aBvkUxDmXDikBzs7lK
	AtgXN7KB41TiQeMXFpguaCpO4bQ7UCdTQ6AcNENTVGlm1jOnsgcQOWNbkMw==
X-Gm-Gg: AZFdTZeR4N3UFMI3HwoleDAlyDhV/WMJ/sscBzjspxZVTKjvwKN+VTFj/4w+i0KhzxZ
	KSKPx9z5wGdQ0nZiQ7Ki2wzBpka29K6sc10CsyiC7YIBL4fZ76tZAGyA24pzX8YyzZUHW6QyQfG
	FrZErzkONBsJhYrC9vKyEr3Aw1Zef+AK1vRGc2A9GSP957CUXdtPsuvWPqSP/2+RwYTdiZy5yvn
	PUdqGUsAPMVgTKpHf5wiNxttT2YmTL1ZAZPRyF+Cby5A8kBvlYUcznLByBVrat7Up03w+d6t/8u
	3ZmZ4dLBv7lwxixhQMuJhigLdUT5T/LRr8+RKt/VNAu5b4OSyckVvvGx7DQortGgksnJeHeJ0uV
	cW0TeR5GE1FXcKpjAez0Crfv/k8/wQtiFPLHdN5YKntGOpDF4LsrhpBO0x0r54EWXOH7TIqwHGu
	xpUAoigjbW2K/ZfbNtc6LSONtY2KXW6BW9jUrI+zZf3Eo8a6PF80rhuPDam5CbszgRjKI+AlfsP
	Q==
X-Received: by 2002:adf:e006:0:10b0:4a6:8012:19a with SMTP id
 ffacd0b85a97d-4abb18cb896mr55130703f8f.22.1796223488072; Wed, 02 Dec 2026
 06:58:08 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com> <sashiko-outbox-240698@kernel.org>
In-Reply-To: <sashiko-outbox-240698@kernel.org>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:27:56 +0530
X-Gm-Features: Aa3M54o280zMu3b2JzZDvY4s3YMpm-0b6l8NLNg_b74BhhIRPdb9W-5Y9wGnGJg
Message-ID: <CAAhSdy1RPjBXRsTPPb8Bv4T1kN7_n1bbnOeQqmB8kmM9oH3nRQ@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Sanitize TLB on both previous and next host CPU
To: sashiko-reviews@lists.linux.dev
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] RISC-V: KVM: unconditional kvm_vcpu_kick() in
>   kvm_riscv_local_tlb_sanitize()
> - [High] RISC-V: KVM: deferred and async tlb_sanitize_mask update in
>   kvm_riscv_local_tlb_sanitize()
> - [Medium] RISC-V: KVM: kvm_riscv_reset_vcpu() clears last_exit_cpu
>   before TLB sanitize
> - [Medium] RISC-V: KVM: HFENCE requests consumed before
>   kvm_riscv_local_tlb_sanitize()
> --
>
> commit fb6737229a46ed1835b0561db70c3203e3250bc6
> Author: Anup Patel <anup.patel@oss.qualcomm.com>
>
> RISC-V: KVM: Sanitize TLB on both previous and next host CPU
>
> This commit adds a per-vCPU cpumask to track host CPUs that need TLB
> sanitization after a vCPU migrates, kicking sibling vCPUs when setting
> their masks.
>
> > diff --git a/arch/riscv/kvm/tlb.c b/arch/riscv/kvm/tlb.c
> > index 2ae34632cdcb1..cfff35d0173ee 100644
> > --- a/arch/riscv/kvm/tlb.c
> > +++ b/arch/riscv/kvm/tlb.c
> > @@ -207,11 +207,32 @@ void kvm_riscv_local_hfence_vvma_all(unsigned lon=
g vmid)
> >
> >  void kvm_riscv_local_tlb_sanitize(struct kvm_vcpu *vcpu)
> >  {
> > -     unsigned long vmid;
> > +     struct kvm_vcpu *tvcpu;
> > +     unsigned long i, vmid;
> >
> > -     if (!kvm_riscv_gstage_vmid_bits() ||
> > -         vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> > -             return;
> > +     if (!cpumask_test_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask)) =
{
> > +             if (!kvm_riscv_gstage_vmid_bits() ||
> > +                 vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> > +                     return;
> > +     }
>
> [Severity: High]
> Can a vCPU still run with stale TLB entries left by a sibling vCPU on the
> same host CPU when the sibling has not yet entered guest mode on another
> CPU?
>
> tlb_sanitize_mask is only updated when the migrating vCPU reaches
> kvm_riscv_local_tlb_sanitize() on a new host CPU:
>
> CPU0                                  CPU1
> vcpu1 runs in guest mode
> vcpu1 exits (last_exit_cpu =3D 0)
> vcpu1 schedules out
>
> vcpu0 runs in guest mode
>   (populates CPU0 TLB)
> vcpu0 exits (last_exit_cpu =3D 0)
> vcpu0 blocks in WFI or schedules out
>
> vcpu1 schedules back on CPU0
> kvm_riscv_local_tlb_sanitize(vcpu1)
>   tlb_sanitize_mask has bit 0 clear
>   last_exit_cpu =3D=3D vcpu1->cpu (0 =3D=3D 0)
>   returns without flushing            (vcpu0 has not entered guest mode)
> vcpu1 enters guest mode               <-- uses vcpu0's stale TLB entries

This is a false positive because VCPUs running on same host CPU
can share TLB entries because same VMID is used for the VCPUs
and ASID allocation inside the Guest uses same ASID for process
across VCPUs.

>
> If vcpu0 and vcpu1 time-share CPU0 without migrating to another CPU,
> last_exit_cpu =3D=3D vcpu->cpu holds for both and CPU0's TLB is never
> sanitized across switches between them.
>
> Also, when vcpu0 does migrate to CPU1 while vcpu1 is running in guest mod=
e
> on CPU0, kvm_vcpu_kick() calls __kvm_vcpu_kick(tvcpu, false), which sends
> an asynchronous reschedule IPI and returns immediately.  vcpu0 then enter=
s
> guest mode on CPU1 before vcpu1 has exited guest mode and flushed CPU0's
> TLB.
>
> [Severity: Medium]
> Can a pending HFENCE or TLB flush request for a vCPU's previous host CPU
> be lost if the vCPU migrates to another CPU and then migrates back before
> reaching kvm_riscv_local_tlb_sanitize()?
>
> In kvm_arch_vcpu_ioctl_run(), kvm_riscv_check_vcpu_requests() runs with
> preemption enabled before kvm_riscv_local_tlb_sanitize():
>
> CPU0                                  CPU1
> vcpu0 exits (last_exit_cpu =3D 0)
> (KVM_REQ_HFENCE queued on vcpu0)
>                                       vcpu0 schedules on CPU1
>                                       kvm_riscv_check_vcpu_requests(vcpu0=
)
>                                         clears KVM_REQ_HFENCE
>                                         flushes TLB on CPU1
>                                       (preempted or guest entry aborts)
> vcpu0 schedules back on CPU0
> kvm_riscv_local_tlb_sanitize(vcpu0)
>   tlb_sanitize_mask has bit 0 clear
>   last_exit_cpu =3D=3D vcpu0->cpu (0 =3D=3D 0)
>   returns without flushing            <-- HFENCE on CPU0 lost
>
> > +
> > +     /*
> > +      * The VCPU might have left stale TLBs on the previous host CPU s=
o
> > +      * mark previous host CPU in the tlb_sanitize_mask of other VCPUs
> > +      * and force VM-exit for other VCPUs using kvm_vcpu_kick().
> > +      */
> > +     if (vcpu->arch.last_exit_cpu > -1 && vcpu->arch.last_exit_cpu !=
=3D vcpu->cpu) {
> > +             kvm_for_each_vcpu(i, tvcpu, vcpu->kvm) {
> > +                     if (tvcpu =3D=3D vcpu)
> > +                             continue;
> > +                     cpumask_set_cpu(vcpu->arch.last_exit_cpu,
> > +                                     &tvcpu->arch.tlb_sanitize_mask);
> > +                     kvm_vcpu_kick(tvcpu);
> > +             }
> > +     }
>
> [Severity: High]
> Does calling kvm_vcpu_kick(tvcpu) unconditionally for every other vCPU in
> the VM force unnecessary VM-exits and spurious WFI wakeups on every vCPU
> migration?

The kvm_vcpu_kick() to every other VCPU is a bit conservative but required
because a vCPU sleeping on host CPU A can resume on host CPU B after
wake-up.

>
> Only a sibling vCPU currently executing on vcpu->arch.last_exit_cpu can
> observe stale TLB entries on that physical CPU.  Kicking every tvcpu send=
s
> reschedule IPIs and forces VM-exits on sibling vCPUs running on unrelated
> host CPUs (which exit and re-enter without flushing because their CPU is
> not set in tlb_sanitize_mask).  For sibling vCPUs sleeping in guest WFI,
> kvm_vcpu_kick() calls kvm_vcpu_wake_up(), which wakes them from
> kvm_vcpu_block() even though they are already outside guest mode,
> inflating halt_wakeup stats and shrinking tvcpu->halt_poll_ns.
>
> In addition, because vcpu->arch.last_exit_cpu is set in every sibling
> vCPU's tlb_sanitize_mask and cpumask_clear_cpu() only clears it on the
> single vCPU that sanitizes that CPU, the remaining N - 2 vCPUs retain the
> bit and perform redundant HFENCE flushes whenever they later run on that
> host CPU.
>
> > diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> > index 8b4f70c77b8f9..84ae8ae194092 100644
> > --- a/arch/riscv/kvm/vcpu.c
> > +++ b/arch/riscv/kvm/vcpu.c
> > @@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *v=
cpu, bool kvm_sbi_reset)
> >
> >       vcpu->arch.last_exit_cpu =3D -1;
> >
> > +     cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
> > +
> >       kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
>
> [Severity: Medium]
> Does resetting vcpu->arch.last_exit_cpu to -1 in kvm_riscv_reset_vcpu()
> drop the pre-reset host CPU before kvm_riscv_local_tlb_sanitize() can
> propagate it to sibling vCPUs?
>
> When a vCPU is reset at runtime via KVM_REQ_VCPU_RESET (from SBI HSM
> hart_start) or KVM_MP_STATE_INIT_RECEIVED, kvm_riscv_reset_vcpu() runs
> before kvm_riscv_local_tlb_sanitize().  Because last_exit_cpu is already
> -1 when the restarted vCPU reaches kvm_riscv_local_tlb_sanitize(), the
> previous host CPU is never set in sibling vCPUs' tlb_sanitize_mask, and
> clearing vcpu->arch.tlb_sanitize_mask also drops any pending sanitization
> requests already queued for this vCPU.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130082259.25=
24917-1-anup.patel@oss.qualcomm.com?part=3D1
>

Regards,
Anup
