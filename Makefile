ifneq ($(KERNELRELEASE),)
ccflags-y += -I$(src)/inc
obj-m := hello1.o hello2.o
else
KDIR ?= /home/kamila/repos/linux-stable

default:
	$(MAKE) -C $(KDIR) M=$$PWD
clean:
	$(MAKE) -C $(KDIR) M=$$PWD clean
endif
