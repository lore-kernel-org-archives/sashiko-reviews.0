Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548460;
	b=Qa68UHZEMVWVDpy/vIdxFdEnTUxRY2DF6wMFYh3gOlhF+jkj2psMkISAy1+6uglWeb5G
	 NCkM9fYSTCLWLdBvNLHW08yfmVOyMngUvHoQGrbRGeI468VKKZGNgVzN209Fg6io3Oa0W
	 iyrje9WDiZPmyIK+WgUa5vDAOUYpOZQS/LGqR5Yu0aMj01ytn/4WcVBKKjESJjsOqAQad
	 izQMXoy8nOCTEdEr2BwGKcyXXZAJgEK5FEplyrBax/Z6dWM7jTiG70u2vDva4ZXCvqLE6
	 sldTWunErJfdGKkxcS3/0+c4Xh/ZPeVGfiUaz+EDwVCc+RhDOX5Gn1JTk4Xb4vCAL2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
	b=1icRVzLr3MXa5kXBl4aXsb+4TmI9MXXF1PHqw+L1sGWybajWjglN2GDhT5lKvkXgL7rb
	 K5NjDcnm9RtQIre7Clc0/TZO14LW9opjGEgcNBILeZ3lo2RBJLKOPMkLiN4+wP3hdVEYW
	 KKKc7ON2iag2Rm8uc0NqMvPQh8dIrl3XE9y3wOxS7bg+ydXdcGDxdhoY3WA/Dbwp3n/1l
	 dRILjJv07nk0vX5UOvhvi+Q7dzF5ipg1aM9/elMg4FaWfrXjPsQvn4UtY2F2mmrZRgiyL
	 BrzH+/lhwf40vzdQOxdXjEjjUcxFz7yVsMX1MYzCIyyJKYbzCDmLCcN4KeXqsVyHDZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlU3ml8M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196A8606A330
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 12:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196A8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlU3ml8M
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820c83584cso5197794d50.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 04:47:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548459; cv=none;
        d=google.com; s=arc-20260327;
        b=O+BVyL14ixmfBNysx8JTiE46jWCnkV2DTP7dHN3BnXAPqLExKm36nfVhBX3zic1mc3
         qXtqRGxdhIeYtRju8JCSyIk6bgSSCcTfXjpOCrpOasR1TInxorqAh3HxqNrurw32v2aE
         0jde3mI31bkD2oPEYoeJk9hCQwUHPckKdrcruo/GPooAzwH1RvtHjRj8tIekpyRygGaA
         F/89nBfXSbyzJLt4ixfXWNPhs9GUus7hnSEY5KuRFsPAak0L0TEcAxsSRyJGgJnrfhlI
         soFE6cll1fJ2O8EPhrdxrWGzHgiPJdi5qX7zG/PhdESCBpiBVwm2lMmKjh9qJM1kXJkl
         fyrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
        fh=k4GpFkB4isH9BQNif7UwVABsPfujsA+5bl3Cv2QldJ0=;
        b=aKi+UFlrde9kykHKpjRzYjLBw6cNUkfmBXMGNrgtGi9QZCdfm9vJwSLQz7o2KI6vcp
         hIOrpEeo+ebCQYQ3orkLMXSC97jxwF519tcjHWtwvKnnyCWtzLm94fgkWq1D6uhMwnv7
         USPANrUzIru1H9PxUDhU6bYV26FCaqKiAF9V9W1nfodgar1e4JCiMO+YfyZfVITrEghv
         tbyx8N/xKad5yBGLmOAaMpASRiyB8rZLi2XXbEnxE4B97jGhpEpbYd91wPIbx4adei1K
         R7ahgNBhKlZulsa+jnCQNjN4LkI6gA6QW7XHvzeSUea2nJDvTBEGXFky4FVl+dCkN91R
         AFaQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548459; x=1799153259; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
        b=WlU3ml8Msl8V/IcCbwTd1GcNT13IVANDr0QCDcFh4oh83MKvMDNdm2ORR0pOTnBIn9
         8AztefI7lfMm62Lk14Tj+ahcdRQfDPa5LGq4QnwUvqUzrntOjxzinqhpmCprpPv4TyWg
         x2D6DCgGmRC2LTgDnoRVb40uO6eFgC7PrS/YInoaX8XXnKBhMADqTFYsGiBFgTQ6K0A1
         vi/rQsH0ASpXz3To5AyX0xS9Rzabp5tDKd50RGz+xJo6O9Gunzyd6xgu/Ky6EtHBqVmM
         9msWOW3Bh82wrASqtthpea70QzcPnwbca0QjD+Xx50K2KTvvBIqz3Sm9fhhjwqAiL/Wi
         S1mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548459; x=1799153259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
        b=nZZSHx9/TKu739g8cWyL54nKqg+gtFB33kGqydevWKHAgh7/b6QEtl4iWsoryzkP/o
         yCExCth8f9V/PdVGJjlbkwbKV1pLjNkGj2oBjCjmWX7hS8VDSBeb4bmy3w9ewbF0TzCq
         fNbZBOA9pl4DVPsl/csBHp0T2GMEkVuPwK/cx4V5WhMvJGo/rEBKaO3QyGJua++WpTcA
         oQFTZOpISv5KIiHn/ZYLqK3hShLWY7O9bGkAs+awG8ldAVjvuJARiSCKwaB8wLrbNX3d
         fxy7wArytMvjh3xw44DA5FbuCJChjgCh+ArNY+1LRXBQsOfCZZe4kTMKN4RCpuCAXUqI
         hHOg==
X-Forwarded-Encrypted: i=1; AL+hErGZHioYZaKzEWCI6PVwFADl7EGOuV7HK1LGWBdWAVJSHX7Yj49S7Yt7SxlEF9NgCootXQzukIhJ3rJdeYTjkvI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdUAoG5sLebxEXNuG5ZN+Bnsu4b5eM6YF20Fh7686c5atUc0Mp
	gPqzVHbf8zhw16WqmDWnOLbkeZednA4zeQIRuP6rAxFpg/kn/kvOQQmtMGR2ASdayEEsWU3mUVs
	Iz0BufWvzz4pXf2pqucz0pJEEMtfSTjI=
X-Gm-Gg: AZFdTZepKk6UADTZPzCHJzBbjF0je9StOlZphrgd4LNFi+Lp05pFgXhBCtkh6W/wfxE
	hQ4DpvtaltnLAXzTRvDcak6Jt9ylXnLESFe4tWvrDX5Z/XIWcVs3DkCXdBpoZEAhaa7gw1hlLId
	KhjP7EbTmnTlOgIAwmqAaatm2FGCKfUBgBnQ6kVorFQmOHKMAoVmyp2VZSRhTmuMqE8EMjyXUhY
	Y0xuQU358kORtQ6zqoXIerGbFrf9u0KzBNtbjNgJttqj8qxoOmDinppu0mVSpNm44wct04dK6hV
	jy9mlAi54q0W9Vga69uvq1DLEta2kB2jEoYszw7VcyyVFiiWoDvjpYbw6nvcQwNpa4icNOVv2Yu
	oqLU6ZY9/lVZpsydSqyZeMniC1Tv/sisMD7BPlXiuEoFO1ImBvUvA2iz2aGB0zjVFUk6QC/yCEd
	hvU1t9Vm7YPUNe0RLwWjsStjmvAOQq0iocxPB85xI6QQ==
X-Received: by 2002:a05:690e:134f:b0:682:326d:6acb with SMTP id
 956f58d0204a3-682326d7412mr3464888d50.41.1798548458461; Tue, 29 Dec 2026
 04:47:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224104541.2811846-1-holyting07@gmail.com>
 <sashiko-outbox-287211@kernel.org> <kupy099i984.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
In-Reply-To: <kupy099i984.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Tue, 29 Dec 2026 21:47:26 +0900
X-Gm-Features: Aa3M54poJiHiWkzRImoEvbWopkfSg6PBUJGm7NIh44XupLe0l0XSpgTkDtbUKgE
Message-ID: <CAMB6_ZiFWVTvzZ9m7e7JDR=oH1Xn7z03oSWNyy7uwK8b_YVZEg@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
To: Vitaly Kuznetsov <vkuznets@redhat.com>
Cc: kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev, seanjc@google.com, 
	pbonzini@redhat.com
Content-Type: multipart/mixed; boundary="000000000000fabc490663c5312b"

--000000000000fabc490663c5312b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 2026/12/29 2:52, Vitaly Kuznetsov wrote:
> I can't say how big of a problem the contention is but I guess we can
> use cached access instead (like how we do async PF or VP assist). Very
> lightly tested (and, obviously, AI-generated) patch attached.

Thanks, Vitaly. Your patch fixes the SMRAM write. I found one issue: it
ignores the return value of kvm_gfn_to_hva_cache_init().

If SIMP points to a page without a memslot, the cache keeps its old GPA
and length. With no previous SIMP setting, the next delivery hits the
WARN_ON_ONCE() in kvm_is_guest_access_ok(), so a guest can trigger it. If
a page was already cached, delivery can write to the old page after a
memslot update.

The attached diff moves cache initialization into synic_deliver_msg(),
like record_steal_time(). Feel free to squash it. My tests with the
combined patch passed on Intel, on AMD under QEMU TCG, and with OVMF. The
diff and tests were AI-assisted.

Please include these trailers in the final patch:

Fixes: 1f4b34f825e8 ("kvm/x86: Hyper-V SynIC timers")
Cc: stable@vger.kernel.org
Reported-by: Kyungjae Lee <holyting07@gmail.com>
Tested-by: Kyungjae Lee <holyting07@gmail.com>

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 29=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 2:52, =
Vitaly Kuznetsov <vkuznets@redhat.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1=
:
>
> sashiko-bot@kernel.org writes:
>
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] KVM: x86: VM-wide last_used_slot contention in
> >   synic_deliver_msg()
> > --
> >
> > commit 8d30636f04918a2f137154370bd0651c291bc922
> > Author: Kyungjae Lee <holyting07@gmail.com>
> >
> > KVM: x86: Don't write SynIC messages into SMRAM
> >
> > This commit changes synic_deliver_msg() to access the SynIC message pag=
e with
> > kvm_read_guest_page() and kvm_write_guest_page() instead of the vCPU-sc=
oped
> > variants so messages go to the default address space rather than SMRAM =
when a
> > timer expires in SMM.
> >
> >> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
> >> index eaa44b68dcc58..b4e7d497db32d 100644
> >> --- a/arch/x86/kvm/hyperv.c
> >> +++ b/arch/x86/kvm/hyperv.c
> >
> > [ ... ]
> >
> >> @@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_=
synic *synic, u32 sint,
> >>       * .msg_pending before checking .message_type.  However, this fun=
ction
> >>       * is only called in vcpu context so the entire update is atomic =
from
> >>       * guest POV and thus the exact order here doesn't matter.
> >> +     *
> >> +     * The message page belongs to the OS.  Don't use the vCPU's curr=
ent
> >> +     * address space, the timer may expire while the vCPU is in SMM a=
nd
> >> +     * the message must not end up in SMRAM.
> >>       */
> >> -    r =3D kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.messag=
e_type,
> >> -                                 msg_off + offsetof(struct hv_message=
,
> >> -                                                    header.message_ty=
pe),
> >> -                                 sizeof(hv_hdr.message_type));
> >> +    r =3D kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type=
,
> >> +                            msg_off + offsetof(struct hv_message,
> >> +                                               header.message_type),
> >> +                            sizeof(hv_hdr.message_type));
> >>      if (r < 0)
> >>              return r;
> >>
> >> @@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_=
synic *synic, u32 sint,
> >>              hv_hdr.message_flags.asu8 =3D 0;
> >>              hv_hdr.message_flags.msg_pending =3D 1;
> >>
> >> -            r =3D kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
> >> -                                          &hv_hdr.message_flags,
> >> -                                          msg_off +
> >> -                                          offsetof(struct hv_message,
> >> -                                                   header.message_fla=
gs),
> >> -                                          sizeof(hv_hdr.message_flags=
));
> >> +            r =3D kvm_write_guest_page(kvm, msg_page_gfn,
> >> +                                     &hv_hdr.message_flags,
> >> +                                     msg_off +
> >> +                                     offsetof(struct hv_message,
> >> +                                              header.message_flags),
> >> +                                     sizeof(hv_hdr.message_flags));
> >>              if (r < 0)
> >>                      return r;
> >>              return -EAGAIN;
> >>      }
> >>
> >> -    r =3D kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_=
off,
> >> -                                  sizeof(src_msg->header) +
> >> -                                  src_msg->header.payload_size);
> >> +    r =3D kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
> >> +                             sizeof(src_msg->header) +
> >> +                             src_msg->header.payload_size);
> >
> > [Severity: Medium]
> > Does switching to kvm_read_guest_page() and kvm_write_guest_page() intr=
oduce
> > VM-wide cacheline contention on slots->last_used_slot?
> >
> > Previously, kvm_vcpu_{read,write}_guest_page() used kvm_vcpu_gfn_to_mem=
slot(),
> > which caches in vcpu->last_used_slot and avoids mutating the VM-wide
> > slots->last_used_slot.  The VM-wide helpers call gfn_to_memslot() twice=
 per
> > message, writing slots->last_used_slot on every miss.
> >
> > In multi-vCPU guests using message-mode Hyper-V synthetic timers whose =
SynIC
> > message pages span multiple RAM memslots, this bounces the struct kvm_m=
emslots
> > cacheline shared with slots->generation and slots->gfn_tree across CPUs=
,
> > degrading concurrent memslot lookups on all vCPUs.
> >
> > Using a per-vCPU gfn_to_hva_cache (as record_steal_time() and
> > apf_put_user_notpresent() do), or looking up address space 0 via
> > search_memslots() without updating slots->last_used_slot, would avoid S=
MRAM
> > without causing this contention.
>
> I can't say how big of a problem the contention is but I guess we can
> use cached access instead (like how we do async PF or VP assist). Very
> lightly tested (and, obviously, AI-generated) patch attached.
>
> --
> Vitaly
>

--000000000000fabc490663c5312b
Content-Type: text/plain; charset="US-ASCII"; name="on-top-of-your-patch.txt"
Content-Disposition: attachment; filename="on-top-of-your-patch.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my8p9x0q0>
X-Attachment-Id: f_my8p9x0q0

LS0tIGEvYXJjaC94ODYva3ZtL2h5cGVydi5jCisrKyBiL2FyY2gveDg2L2t2bS9oeXBlcnYuYwpA
QCAtMzA4LDEwICszMDgsNiBAQCBzdGF0aWMgaW50IHN5bmljX3NldF9tc3Ioc3RydWN0IGt2bV92
Y3B1CiAJCQkJYnJlYWs7CiAJCQl9CiAJCXN5bmljLT5tc2dfcGFnZSA9IGRhdGE7Ci0JCS8qIE5v
dGU6IGt2bV9nZm5fdG9faHZhX2NhY2hlX2luaXQoKSBhbHdheXMgdXNlcyBub24tU01NIGFkZHJl
c3Mgc3BhY2UgKi8KLQkJaWYgKGRhdGEgJiBIVl9TWU5JQ19TSU1QX0VOQUJMRSkKLQkJCWt2bV9n
Zm5fdG9faHZhX2NhY2hlX2luaXQodmNwdS0+a3ZtLCAmc3luaWMtPm1zZ19wYWdlX2hjLAotCQkJ
CQkJICBkYXRhICYgUEFHRV9NQVNLLCBQQUdFX1NJWkUpOwogCQlpZiAoIWhvc3QpCiAJCQlzeW5p
Y19leGl0KHN5bmljLCBtc3IpOwogCQlicmVhazsKQEAgLTc4MSwxMiArNzc3LDIwIEBAIHN0YXRp
YyBpbnQgc3luaWNfZGVsaXZlcl9tc2coc3RydWN0IGt2bV8KIAlzdHJ1Y3Qga3ZtX3ZjcHUgKnZj
cHUgPSBodl9zeW5pY190b192Y3B1KHN5bmljKTsKIAlzdHJ1Y3QgZ2ZuX3RvX2h2YV9jYWNoZSAq
bXNnX3BhZ2VfaGMgPSAmc3luaWMtPm1zZ19wYWdlX2hjOwogCWludCBtc2dfb2ZmID0gb2Zmc2V0
b2Yoc3RydWN0IGh2X21lc3NhZ2VfcGFnZSwgc2ludF9tZXNzYWdlW3NpbnRdKTsKKwlncGFfdCBt
c2dfcGFnZV9ncGEgPSBzeW5pYy0+bXNnX3BhZ2UgJiBQQUdFX01BU0s7CiAJc3RydWN0IGh2X21l
c3NhZ2VfaGVhZGVyIGh2X2hkcjsKIAlpbnQgcjsKIAogCWlmICghKHN5bmljLT5tc2dfcGFnZSAm
IEhWX1NZTklDX1NJTVBfRU5BQkxFKSkKIAkJcmV0dXJuIC1FTk9FTlQ7CiAKKwkvKiBOb3RlOiBr
dm1fZ2ZuX3RvX2h2YV9jYWNoZV9pbml0KCkgYWx3YXlzIHVzZXMgbm9uLVNNTSBhZGRyZXNzIHNw
YWNlICovCisJaWYgKChtc2dfcGFnZV9oYy0+Z3BhICE9IG1zZ19wYWdlX2dwYSB8fCAhbXNnX3Bh
Z2VfaGMtPmxlbiB8fAorCSAgICAga3ZtX2lzX2Vycm9yX2h2YShtc2dfcGFnZV9oYy0+aHZhKSkg
JiYKKwkgICAga3ZtX2dmbl90b19odmFfY2FjaGVfaW5pdCh2Y3B1LT5rdm0sIG1zZ19wYWdlX2hj
LCBtc2dfcGFnZV9ncGEsCisJCQkJICAgICAgUEFHRV9TSVpFKSkKKwkJcmV0dXJuIC1FRkFVTFQ7
CisKIAkvKgogCSAqIFN0cmljdGx5IGZvbGxvd2luZyB0aGUgc3BlYy1tYW5kYXRlZCBvcmRlcmlu
ZyB3b3VsZCBhc3N1bWUgc2V0dGluZwogCSAqIC5tc2dfcGVuZGluZyBiZWZvcmUgY2hlY2tpbmcg
Lm1lc3NhZ2VfdHlwZS4gIEhvd2V2ZXIsIHRoaXMgZnVuY3Rpb24K
--000000000000fabc490663c5312b--
