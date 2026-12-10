import { Platform, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';

export function MasterLayout({ children }: { children: React.ReactNode }) {
  if (Platform.OS === 'ios') {
    return (
      <ScrollView
        className="flex-1"
        contentInsetAdjustmentBehavior="automatic"
        contentContainerClassName="px-4 py-2"
      >
        {children}
      </ScrollView>
    );
  }

  return (
    <SafeAreaView className="flex-1" edges={['bottom', 'left', 'right']}>
      <ScrollView contentContainerClassName="px-4 py-2">{children}</ScrollView>
    </SafeAreaView>
  );
}
